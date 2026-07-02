import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:namizo/core/constants.dart';
import 'package:namizo/core/defaults.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../services/episodes.dart';

// Global SharedPreferences Provider overridden in main.dart
final sharedPreferencesProvider = Provider<SharedPreferences>((ref) {
  throw UnimplementedError('sharedPreferencesProvider must be overridden in ProviderScope');
});

// Playback Speed Provider
final playbackSpeedProvider =
    StateNotifierProvider<PlaybackSpeedNotifier, double>((ref) {
      final prefs = ref.watch(sharedPreferencesProvider);
      return PlaybackSpeedNotifier(prefs);
    });

class PlaybackSpeedNotifier extends StateNotifier<double> {
  final SharedPreferences _prefs;

  PlaybackSpeedNotifier(this._prefs) : super(UserConfig.defaultPlaybackSpeed) {
    state = _prefs.getDouble(playbackSpeedKey) ?? UserConfig.defaultPlaybackSpeed;
  }

  Future<void> setSpeed(double speed) async {
    state = speed;
    await _prefs.setDouble(playbackSpeedKey, speed);
  }
}

// Video Quality Provider
final videoQualityProvider =
    StateNotifierProvider<VideoQualityNotifier, String>((ref) {
      final prefs = ref.watch(sharedPreferencesProvider);
      return VideoQualityNotifier(prefs);
    });

class VideoQualityNotifier extends StateNotifier<String> {
  final SharedPreferences _prefs;

  VideoQualityNotifier(this._prefs) : super(UserConfig.defaultVideoQuality) {
    state = _prefs.getString(videoQualityKey) ?? UserConfig.defaultVideoQuality;
  }

  Future<void> setQuality(String quality) async {
    state = quality;
    await _prefs.setString(videoQualityKey, quality);
  }

  String get displayName {
    switch (state) {
      case 'auto':
        return 'Auto (Best Available)';
      case '2160p':
        return '4K (2160p)';
      case '1080p':
        return 'Full HD (1080p)';
      case '720p':
        return 'HD (720p)';
      case '480p':
        return 'SD (480p)';
      default:
        return 'Auto';
    }
  }
}

// Subtitle Enabled Provider
final subtitlesEnabledProvider =
    StateNotifierProvider<SubtitlesEnabledNotifier, bool>((ref) {
      final prefs = ref.watch(sharedPreferencesProvider);
      return SubtitlesEnabledNotifier(prefs);
    });

class SubtitlesEnabledNotifier extends StateNotifier<bool> {
  final SharedPreferences _prefs;

  SubtitlesEnabledNotifier(this._prefs) : super(UserConfig.defaultSubtitlesEnabled) {
    state = _prefs.getBool(subtitlesEnabledKey) ?? UserConfig.defaultSubtitlesEnabled;
  }

  Future<void> toggle() async {
    state = !state;
    await _prefs.setBool(subtitlesEnabledKey, state);
  }
}

// Animations Enabled Provider
final animationsEnabledProvider =
    StateNotifierProvider<AnimationsEnabledNotifier, bool>((ref) {
      final prefs = ref.watch(sharedPreferencesProvider);
      return AnimationsEnabledNotifier(prefs);
    });

class AnimationsEnabledNotifier extends StateNotifier<bool> {
  final SharedPreferences _prefs;

  AnimationsEnabledNotifier(this._prefs) : super(UserConfig.defaultAnimationsEnabled) {
    state = _prefs.getBool(animationsEnabledKey) ?? UserConfig.defaultAnimationsEnabled;
  }

  Future<void> toggle() async {
    state = !state;
    await _prefs.setBool(animationsEnabledKey, state);
  }
}

// Anime Sub/Dub Preference Provider
final animeSubDubProvider = StateNotifierProvider<AnimeSubDubNotifier, String>((
  ref,
) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return AnimeSubDubNotifier(prefs);
});

class AnimeSubDubNotifier extends StateNotifier<String> {
  final SharedPreferences _prefs;

  AnimeSubDubNotifier(this._prefs) : super(UserConfig.defaultAnimeSubDubPreference) {
    state = _prefs.getString(animeSubDubKey) ?? UserConfig.defaultAnimeSubDubPreference;
  }

  Future<void> setPreference(String preference) async {
    if (preference != 'sub' && preference != 'dub') return;
    state = preference;
    await _prefs.setString(animeSubDubKey, preference);
  }

  String get displayName {
    return state == 'sub' ? 'Subtitled (Sub)' : 'Dubbed (Dub)';
  }
}

// AniList Auto Sync Provider
final aniListAutoSyncProvider =
    StateNotifierProvider<AniListAutoSyncNotifier, bool>((ref) {
      final prefs = ref.watch(sharedPreferencesProvider);
      return AniListAutoSyncNotifier(prefs);
    });

class AniListAutoSyncNotifier extends StateNotifier<bool> {
  final SharedPreferences _prefs;

  AniListAutoSyncNotifier(this._prefs) : super(UserConfig.defaultAniListAutoSync) {
    state = _prefs.getBool(aniListAutoSyncKey) ?? UserConfig.defaultAniListAutoSync;
  }

  Future<void> setEnabled(bool enabled) async {
    state = enabled;
    await _prefs.setBool(aniListAutoSyncKey, enabled);
  }
}

// Episode Check Enabled Provider
final episodeCheckEnabledProvider =
    StateNotifierProvider<EpisodeCheckEnabledNotifier, bool>((ref) {
      final prefs = ref.watch(sharedPreferencesProvider);
      return EpisodeCheckEnabledNotifier(prefs);
    });

class EpisodeCheckEnabledNotifier extends StateNotifier<bool> {
  final SharedPreferences _prefs;

  EpisodeCheckEnabledNotifier(this._prefs) : super(UserConfig.defaultEpisodeCheckEnabled) {
    state = _prefs.getBool(episodeCheckEnabledKey) ?? UserConfig.defaultEpisodeCheckEnabled;
  }

  Future<void> toggle() async {
    final newValue = !state;
    state = newValue;
    await EpisodeCheckService.setEnabled(newValue);
  }

  Future<void> setEnabled(bool enabled) async {
    state = enabled;
    await EpisodeCheckService.setEnabled(enabled);
  }
}

// Episode Check Frequency Provider
final episodeCheckFrequencyProvider =
    StateNotifierProvider<EpisodeCheckFrequencyNotifier, int>((ref) {
      final prefs = ref.watch(sharedPreferencesProvider);
      return EpisodeCheckFrequencyNotifier(prefs);
    });

class EpisodeCheckFrequencyNotifier extends StateNotifier<int> {
  final SharedPreferences _prefs;

  EpisodeCheckFrequencyNotifier(this._prefs)
    : super(UserConfig.defaultEpisodeCheckFrequencyHours) {
    state = _prefs.getInt(episodeCheckFrequencyKey) ?? UserConfig.defaultEpisodeCheckFrequencyHours;
  }

  Future<void> setFrequency(int hours) async {
    state = hours;
    await EpisodeCheckService.setFrequency(hours);
  }

  String get displayName {
    switch (state) {
      case 12:
        return 'Every 12 hours';
      case 24:
        return 'Daily';
      case 48:
        return 'Every 2 days';
      default:
        return 'Every $state hours';
    }
  }
}

final episodeCheckLastCheckRefreshProvider = StateProvider<int>((ref) => 0);

final lastEpisodeCheckTimeProvider = FutureProvider<DateTime?>((ref) async {
  ref.watch(episodeCheckLastCheckRefreshProvider);
  return EpisodeCheckService.getLastCheckTime();
});

final easterEggVersionTapCountProvider = StateProvider<int>((ref) => 0);

final easterEggUnlockedProvider =
    StateNotifierProvider<EasterEggUnlockedNotifier, bool>((ref) {
      final prefs = ref.watch(sharedPreferencesProvider);
      return EasterEggUnlockedNotifier(prefs);
    });

class EasterEggUnlockedNotifier extends StateNotifier<bool> {
  final SharedPreferences _prefs;

  EasterEggUnlockedNotifier(this._prefs) : super(false) {
    final wasEnabledBefore = _prefs.getBool(easterEggHomeLogoKey) ?? false;
    state = _prefs.getBool(easterEggUnlockedKey) ?? wasEnabledBefore;
  }

  Future<void> setUnlocked(bool unlocked) async {
    state = unlocked;
    await _prefs.setBool(easterEggUnlockedKey, unlocked);
  }
}

final easterEggHomeLogoProvider =
    StateNotifierProvider<EasterEggHomeLogoNotifier, bool>((ref) {
      final prefs = ref.watch(sharedPreferencesProvider);
      return EasterEggHomeLogoNotifier(prefs);
    });

class EasterEggHomeLogoNotifier extends StateNotifier<bool> {
  final SharedPreferences _prefs;

  EasterEggHomeLogoNotifier(this._prefs) : super(false) {
    state = _prefs.getBool(easterEggHomeLogoKey) ?? false;
  }

  Future<void> setEnabled(bool enabled) async {
    state = enabled;
    await _prefs.setBool(easterEggHomeLogoKey, enabled);
  }
}

final hideAdultContentProvider =
    StateNotifierProvider<HideAdultContentNotifier, bool>((ref) {
      final prefs = ref.watch(sharedPreferencesProvider);
      return HideAdultContentNotifier(prefs);
    });

class HideAdultContentNotifier extends StateNotifier<bool> {
  final SharedPreferences _prefs;

  HideAdultContentNotifier(this._prefs) : super(true) {
    state = _prefs.getBool(hideAdultContentKey) ?? true;
  }

  Future<void> setEnabled(bool enabled) async {
    state = enabled;
    await _prefs.setBool(hideAdultContentKey, enabled);
  }
}

final hideSpoilersProvider = StateNotifierProvider<HideSpoilersNotifier, bool>((
  ref,
) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return HideSpoilersNotifier(prefs);
});

class HideSpoilersNotifier extends StateNotifier<bool> {
  final SharedPreferences _prefs;

  HideSpoilersNotifier(this._prefs) : super(UserConfig.defaultHideSpoilers) {
    state = _prefs.getBool(hideSpoilersKey) ?? UserConfig.defaultHideSpoilers;
  }

  Future<void> setEnabled(bool enabled) async {
    state = enabled;
    await _prefs.setBool(hideSpoilersKey, enabled);
  }
}

final scheduleTrackedOnlyProvider =
    StateNotifierProvider<ScheduleTrackedOnlyNotifier, bool>((ref) {
      final prefs = ref.watch(sharedPreferencesProvider);
      return ScheduleTrackedOnlyNotifier(prefs);
    });

class ScheduleTrackedOnlyNotifier extends StateNotifier<bool> {
  final SharedPreferences _prefs;

  ScheduleTrackedOnlyNotifier(this._prefs) : super(false) {
    state = _prefs.getBool(scheduleTrackedOnlyKey) ?? false;
  }

  Future<void> setEnabled(bool enabled) async {
    state = enabled;
    await _prefs.setBool(scheduleTrackedOnlyKey, enabled);
  }
}

final scheduleTrackedHintDismissedProvider =
    StateNotifierProvider<ScheduleTrackedHintDismissedNotifier, bool>((ref) {
      final prefs = ref.watch(sharedPreferencesProvider);
      return ScheduleTrackedHintDismissedNotifier(prefs);
    });

class ScheduleTrackedHintDismissedNotifier extends StateNotifier<bool> {
  final SharedPreferences _prefs;

  ScheduleTrackedHintDismissedNotifier(this._prefs) : super(false) {
    state = _prefs.getBool(scheduleTrackedHintDismissedKey) ?? false;
  }

  Future<void> dismissForever() async {
    state = true;
    await _prefs.setBool(scheduleTrackedHintDismissedKey, true);
  }
}

final themeModeProvider = StateNotifierProvider<ThemeModeNotifier, ThemeMode>((
  ref,
) {
  final prefs = ref.watch(sharedPreferencesProvider);
  return ThemeModeNotifier(prefs);
});

String themeModeDisplayName(ThemeMode mode) {
  switch (mode) {
    case ThemeMode.system:
      return 'Follow system';
    case ThemeMode.dark:
      return 'Dark';
    case ThemeMode.light:
      return 'Follow system';
  }
}

class ThemeModeNotifier extends StateNotifier<ThemeMode> {
  final SharedPreferences _prefs;

  ThemeModeNotifier(this._prefs) : super(ThemeMode.system) {
    final rawMode = _prefs.getString(themeModeKey) ?? UserConfig.defaultThemeMode;
    state = _fromStorageValue(rawMode);
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    state = mode;
    await _prefs.setString(themeModeKey, _toStorageValue(mode));
  }

  ThemeMode _fromStorageValue(String value) {
    switch (value) {
      case 'dark':
        return ThemeMode.dark;
      case 'light':
        return ThemeMode.light;
      case 'system':
      default:
        return ThemeMode.system;
    }
  }

  String _toStorageValue(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.dark:
        return 'dark';
      case ThemeMode.light:
        return 'light';
      case ThemeMode.system:
        return 'system';
    }
  }
}

final homeFeedOrderProvider =
    StateNotifierProvider<HomeFeedOrderNotifier, List<String>>((ref) {
      final prefs = ref.watch(sharedPreferencesProvider);
      return HomeFeedOrderNotifier(prefs);
    });

class HomeFeedOrderNotifier extends StateNotifier<List<String>> {
  final SharedPreferences _prefs;

  HomeFeedOrderNotifier(this._prefs) : super(UserConfig.defaultHomeFeedOrder) {
    final raw = _prefs.getString(homeFeedOrderKey)?.trim() ?? '';
    if (raw.isEmpty) {
      state = List<String>.from(UserConfig.defaultHomeFeedOrder);
      return;
    }

    final parsed = raw
        .split(',')
        .map((item) => item.trim())
        .where((item) => item.isNotEmpty && _allowed.contains(item))
        .toList(growable: false);

    state = _normalize(parsed);
  }

  static const List<String> _allowed = UserConfig.defaultHomeFeedOrder;

  Future<void> setOrder(List<String> order) async {
    final normalized = _normalize(order);
    state = normalized;
    await _prefs.setString(homeFeedOrderKey, normalized.join(','));
  }

  List<String> _normalize(List<String> order) {
    final seen = <String>{};
    final normalized = <String>[];

    for (final key in order) {
      if (!_allowed.contains(key)) continue;
      if (!seen.add(key)) continue;
      normalized.add(key);
    }
    for (final key in _allowed) {
      if (seen.add(key)) normalized.add(key);
    }
    return normalized;
  }
}

final updateReminderDisabledProvider =
    StateNotifierProvider<UpdateReminderDisabledNotifier, bool>((ref) {
      final prefs = ref.watch(sharedPreferencesProvider);
      return UpdateReminderDisabledNotifier(prefs);
    });

class UpdateReminderDisabledNotifier extends StateNotifier<bool> {
  final SharedPreferences _prefs;

  UpdateReminderDisabledNotifier(this._prefs) : super(false) {
    state = _prefs.getBool(updateReminderDisabledKey) ?? false;
  }

  Future<void> setDisabled(bool disabled) async {
    state = disabled;
    await _prefs.setBool(updateReminderDisabledKey, disabled);
  }
}
