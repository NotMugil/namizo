import 'dart:async';
import 'dart:ui';
import 'dart:convert';
import 'dart:io';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:workmanager/workmanager.dart';
import 'package:namizo/core/config.dart';
import 'package:namizo/core/constants.dart';
import 'package:namizo/core/defaults.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:namizo/models/user/new_episode.dart';
import 'package:namizo/cache/database.dart';

/// Service for checking new episodes of watchlist TV shows.
/// Uses WorkManager for battery-efficient background tasks (Android/iOS only).
class EpisodeCheckService {
  static const String _taskName = 'episodeCheckTask';
  static const String _lastCheckKey = lastEpisodeCheckKey;
  static const String _frequencyKey = episodeCheckFrequencyKey;
  static const String _enabledKey = episodeCheckEnabledKey;

  static final FlutterLocalNotificationsPlugin _notifications =
      FlutterLocalNotificationsPlugin();

  static AppDatabase? _dbInstance;
  static AppDatabase get db => _dbInstance ??= AppDatabase();

  static final List<NewEpisode> _cachedEpisodes = [];
  static bool _loaded = false;

  static Future<void> init() async {
    await _initNotifications();
    await _loadEpisodes();

    if (_supportsBackgroundTasks) {
      await Workmanager().initialize(
        episodeCheckCallbackDispatcher,
      );

      final prefs = await SharedPreferences.getInstance();
      final enabled =
          prefs.getBool(_enabledKey) ?? UserConfig.defaultEpisodeCheckEnabled;
      if (enabled) {
        await registerPeriodicTask();
      }
    }
  }

  static Future<void> refresh() async {
    await _loadEpisodes();
  }

  static Future<void> _loadEpisodes() async {
    try {
      final list = await db.entriesDao.getAllNewEpisodes();
      _cachedEpisodes.clear();
      _cachedEpisodes.addAll(list.map(_toModel));
      _loaded = true;
    } catch (_) {}
  }

  static Future<({int latestEpisode, String status})?> _fetchAniListLatest(int showId) async {
    try {
      final client = HttpClient();
      final request = await client.postUrl(Uri.parse('https://graphql.anilist.co'));
      request.headers.contentType = ContentType.json;
      
      final query = r'''
query MediaDetails($malId: Int) {
  Media(idMal: $malId, type: ANIME) {
    episodes
    status
  }
}
''';
      
      request.write(jsonEncode({
        'query': query,
        'variables': {'malId': showId},
      }));
      
      final response = await request.close();
      if (response.statusCode == 200) {
        final body = await response.transform(utf8.decoder).join();
        final data = jsonDecode(body);
        final media = data['data']?['Media'];
        if (media is Map) {
          final episodes = (media['episodes'] as num?)?.toInt() ?? 0;
          final status = media['status']?.toString() ?? '';
          client.close();
          return (latestEpisode: episodes, status: status);
        }
      }
      client.close();
      return null;
    } catch (_) {
      return null;
    }
  }

  static bool get _supportsBackgroundTasks => true;

  static Future<void> _initNotifications() async {
    try {
      const androidSettings = AndroidInitializationSettings(
        '@mipmap/ic_launcher',
      );
      const initSettings = InitializationSettings(android: androidSettings);

      await _notifications.initialize(
        settings: initSettings,
        onDidReceiveNotificationResponse: _onNotificationTap,
      );

      await _notifications
          .resolvePlatformSpecificImplementation<
            AndroidFlutterLocalNotificationsPlugin
          >()
          ?.requestNotificationsPermission();
    } catch (_) {
      // Notification initialization failed — app still works without notifications.
    }
  }

  static void _onNotificationTap(NotificationResponse response) {
    // Navigation on tap is handled by the app when it resumes.
  }

  static Future<void> registerPeriodicTask() async {
    if (!_supportsBackgroundTasks) return;

    final prefs = await SharedPreferences.getInstance();
    final frequencyHours =
        prefs.getInt(_frequencyKey) ??
        UserConfig.defaultEpisodeCheckFrequencyHours;

    await Workmanager().cancelByUniqueName(_taskName);
    await Workmanager().registerPeriodicTask(
      _taskName,
      _taskName,
      frequency: Duration(hours: frequencyHours),
      constraints: Constraints(
        networkType: NetworkType.unmetered,
        requiresBatteryNotLow: true,
        requiresCharging: false,
      ),
      existingWorkPolicy: ExistingPeriodicWorkPolicy.replace,
      backoffPolicy: BackoffPolicy.exponential,
      backoffPolicyDelay: const Duration(minutes: 10),
    );
  }

  static Future<void> cancelPeriodicTask() async {
    if (!_supportsBackgroundTasks) return;
    await Workmanager().cancelByUniqueName(_taskName);
  }

  static Future<int> getFrequency() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getInt(_frequencyKey) ??
        UserConfig.defaultEpisodeCheckFrequencyHours;
  }

  static Future<void> setFrequency(int hours) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_frequencyKey, hours);

    final enabled =
        prefs.getBool(_enabledKey) ?? UserConfig.defaultEpisodeCheckEnabled;
    if (enabled) {
      await registerPeriodicTask();
    }
  }

  static Future<bool> isEnabled() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_enabledKey) ?? UserConfig.defaultEpisodeCheckEnabled;
  }

  static Future<void> setEnabled(bool enabled) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_enabledKey, enabled);

    if (enabled) {
      await registerPeriodicTask();
    } else {
      await cancelPeriodicTask();
    }
  }

  static Future<DateTime?> getLastCheckTime() async {
    final prefs = await SharedPreferences.getInstance();
    final timestamp = prefs.getInt(_lastCheckKey);
    return timestamp != null
        ? DateTime.fromMillisecondsSinceEpoch(timestamp)
        : null;
  }

  static List<NewEpisode> getNewEpisodes() {
    return List.from(_cachedEpisodes);
  }

  static int getUnreadCount() {
    return _cachedEpisodes.where((e) => !e.isRead).length;
  }

  static Future<void> markAsRead(String key) async {
    final index = _cachedEpisodes.indexWhere((e) => e.key == key);
    if (index != -1) {
      final updated = _cachedEpisodes[index].copyWith(isRead: true);
      _cachedEpisodes[index] = updated;
      await db.entriesDao.addNewEpisode(_toTableData(updated));
    }
  }

  static Future<void> markAllAsRead() async {
    for (var i = 0; i < _cachedEpisodes.length; i++) {
      if (!_cachedEpisodes[i].isRead) {
        final updated = _cachedEpisodes[i].copyWith(isRead: true);
        _cachedEpisodes[i] = updated;
        await db.entriesDao.addNewEpisode(_toTableData(updated));
      }
    }
  }

  static Future<void> clearAll() async {
    _cachedEpisodes.clear();
    await db.entriesDao.clearAllNewEpisodes();
  }

  static Future<int> checkNow() async {
    return _performEpisodeCheck();
  }

  static Future<void> initNotificationsForBackground() async {
    await _initNotifications();
  }

  static Future<int> performEpisodeCheckForBackground() async {
    return _performEpisodeCheck();
  }

  static Future<int> _performEpisodeCheck() async {
    try {
      final connectivity = await Connectivity().checkConnectivity();
      if (connectivity.contains(ConnectivityResult.none)) return 0;

      final watchListItems = await db.entriesDao.getAllItems();
      final tvShows = watchListItems.where((item) => item.mediaType == 'tv').toList();

      if (tvShows.isEmpty) return 0;

      final prefs = await SharedPreferences.getInstance();
      final lastCheckTimestamp = prefs.getInt(_lastCheckKey);
      final lastCheck = lastCheckTimestamp != null
          ? DateTime.fromMillisecondsSinceEpoch(lastCheckTimestamp)
          : DateTime.now().subtract(const Duration(days: 7));

      var newEpisodesFound = 0;
      final newEpisodesList = <NewEpisode>[];

      for (final show in tvShows) {
        try {
          await Future.delayed(const Duration(milliseconds: 500));

          final episodes = await _checkShowForNewEpisodes(
            show.id,
            show.title,
            show.posterPath,
            lastCheck,
          );

          for (final episode in episodes) {
            final existing = await db.entriesDao.getNewEpisode(episode.key);
            if (existing == null) {
              await db.entriesDao.addNewEpisode(_toTableData(episode));
              newEpisodesList.add(episode);
              newEpisodesFound++;
            }
          }
        } catch (_) {
          // Skip shows that fail to fetch — continue with others.
        }
      }

      await prefs.setInt(_lastCheckKey, DateTime.now().millisecondsSinceEpoch);

      if (newEpisodesFound > 0) {
        await _showNewEpisodeNotification(newEpisodesList);
        await _loadEpisodes(); // Reload cache
      }

      return newEpisodesFound;
    } catch (_) {
      return 0;
    }
  }

  static Future<List<NewEpisode>> _checkShowForNewEpisodes(
    int showId,
    String showName,
    String? posterPath,
    DateTime since,
  ) async {
    final newEpisodes = <NewEpisode>[];

    try {
      final details = await _fetchAniListLatest(showId);
      if (details == null) return [];
      
      final latestEpisode = details.latestEpisode;
      if (latestEpisode <= 0) return [];

      final status = details.status.toLowerCase();
      if (status.contains('not yet') || status.contains('upcoming')) {
        return [];
      }

      final existingEpisodes = await db.entriesDao.getAllNewEpisodes();
      var highestKnownEpisode = 0;
      for (final existing in existingEpisodes) {
        if (existing.showId == showId &&
            existing.episodeNumber > highestKnownEpisode) {
          highestKnownEpisode = existing.episodeNumber;
        }
      }

      if (latestEpisode <= highestKnownEpisode) return [];

      final startEpisode =
          highestKnownEpisode == 0 ? latestEpisode : highestKnownEpisode + 1;

      final airDate = DateTime.now();

      for (var ep = startEpisode; ep <= latestEpisode; ep++) {
        newEpisodes.add(
          NewEpisode(
            showId: showId,
            showName: showName,
            seasonNumber: 1,
            episodeNumber: ep,
            episodeName: 'Episode $ep',
            posterPath: posterPath,
            airDate: airDate.isAfter(since) ? airDate : DateTime.now(),
            detectedAt: DateTime.now(),
          ),
        );
      }
    } catch (_) {
      // Silently skip — show will be re-checked next cycle.
    }

    return newEpisodes;
  }

  static Future<void> _showNewEpisodeNotification(
    List<NewEpisode> episodes,
  ) async {
    if (episodes.isEmpty) return;

    const androidDetails = AndroidNotificationDetails(
      AppConfigurations.newEpisodesBoxName,
      'New Episodes',
      channelDescription:
          'Notifications for new episodes of shows in your watchlist',
      importance: Importance.high,
      priority: Priority.high,
      icon: '@mipmap/ic_launcher',
      color: Color(0xFFE50914),
      groupKey: 'new_episodes_group',
    );

    const iosDetails = DarwinNotificationDetails(
      presentAlert: true,
      presentBadge: true,
      presentSound: true,
    );

    const details = NotificationDetails(android: androidDetails, iOS: iosDetails);

    if (episodes.length == 1) {
      final episode = episodes.first;
      await _notifications.show(
        id: episode.hashCode,
        title: 'New Episode Available!',
        body: '${episode.showName} S${episode.seasonNumber}E${episode.episodeNumber}: ${episode.episodeName}',
        notificationDetails: details,
        payload: '${episode.showId}',
      );
    } else {
      final showNames = episodes.map((e) => e.showName).toSet().toList();
      final title = showNames.length == 1
          ? showNames.first
          : '${episodes.length} New Episodes';
      final body = showNames.length == 1
          ? '${episodes.length} new episodes available'
          : 'New episodes from ${showNames.take(3).join(", ")}${showNames.length > 3 ? " and more" : ""}';

      await _notifications.show(
        id: DateTime.now().millisecondsSinceEpoch ~/ 1000,
        title: title,
        body: body,
        notificationDetails: details,
      );
    }
  }

  static NewEpisode _toModel(NewEpisodeTableData data) {
    return NewEpisode(
      showId: data.showId,
      showName: data.showName,
      seasonNumber: data.seasonNumber,
      episodeNumber: data.episodeNumber,
      episodeName: data.episodeName,
      posterPath: data.posterPath,
      airDate: data.airDate,
      detectedAt: data.detectedAt,
      isRead: data.isRead,
    );
  }

  static NewEpisodeTableData _toTableData(NewEpisode model) {
    return NewEpisodeTableData(
      key: model.key,
      showId: model.showId,
      showName: model.showName,
      seasonNumber: model.seasonNumber,
      episodeNumber: model.episodeNumber,
      episodeName: model.episodeName,
      posterPath: model.posterPath,
      airDate: model.airDate,
      detectedAt: model.detectedAt,
      isRead: model.isRead,
    );
  }
}

/// WorkManager callback dispatcher (must be a top-level function).
@pragma('vm:entry-point')
void episodeCheckCallbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    try {
      await EpisodeCheckService.initNotificationsForBackground();
      await EpisodeCheckService.performEpisodeCheckForBackground();
      return true;
    } catch (_) {
      return false;
    }
  });
}
