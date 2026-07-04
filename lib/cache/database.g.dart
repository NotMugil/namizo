// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $WatchHistoriesTable extends WatchHistories
    with TableInfo<$WatchHistoriesTable, WatchHistoryTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WatchHistoriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _tmdbIdMeta = const VerificationMeta('tmdbId');
  @override
  late final GeneratedColumn<int> tmdbId = GeneratedColumn<int>(
      'tmdb_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _mediaTypeMeta =
      const VerificationMeta('mediaType');
  @override
  late final GeneratedColumn<String> mediaType = GeneratedColumn<String>(
      'media_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _posterPathMeta =
      const VerificationMeta('posterPath');
  @override
  late final GeneratedColumn<String> posterPath = GeneratedColumn<String>(
      'poster_path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _currentSeasonMeta =
      const VerificationMeta('currentSeason');
  @override
  late final GeneratedColumn<int> currentSeason = GeneratedColumn<int>(
      'current_season', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _currentEpisodeMeta =
      const VerificationMeta('currentEpisode');
  @override
  late final GeneratedColumn<int> currentEpisode = GeneratedColumn<int>(
      'current_episode', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _totalSeasonsMeta =
      const VerificationMeta('totalSeasons');
  @override
  late final GeneratedColumn<int> totalSeasons = GeneratedColumn<int>(
      'total_seasons', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _totalEpisodesMeta =
      const VerificationMeta('totalEpisodes');
  @override
  late final GeneratedColumn<int> totalEpisodes = GeneratedColumn<int>(
      'total_episodes', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _lastPositionSecondsMeta =
      const VerificationMeta('lastPositionSeconds');
  @override
  late final GeneratedColumn<int> lastPositionSeconds = GeneratedColumn<int>(
      'last_position_seconds', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _totalDurationSecondsMeta =
      const VerificationMeta('totalDurationSeconds');
  @override
  late final GeneratedColumn<int> totalDurationSeconds = GeneratedColumn<int>(
      'total_duration_seconds', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _progressPercentMeta =
      const VerificationMeta('progressPercent');
  @override
  late final GeneratedColumn<double> progressPercent = GeneratedColumn<double>(
      'progress_percent', aliasedName, false,
      type: DriftSqlType.double, requiredDuringInsert: true);
  static const VerificationMeta _lastWatchedAtMeta =
      const VerificationMeta('lastWatchedAt');
  @override
  late final GeneratedColumn<DateTime> lastWatchedAt =
      GeneratedColumn<DateTime>('last_watched_at', aliasedName, false,
          type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _createdAtMeta =
      const VerificationMeta('createdAt');
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
      'created_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _isCompletedMeta =
      const VerificationMeta('isCompleted');
  @override
  late final GeneratedColumn<bool> isCompleted = GeneratedColumn<bool>(
      'is_completed', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("is_completed" IN (0, 1))'));
  static const VerificationMeta _episodesJsonMeta =
      const VerificationMeta('episodesJson');
  @override
  late final GeneratedColumn<String> episodesJson = GeneratedColumn<String>(
      'episodes_json', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [
        id,
        tmdbId,
        mediaType,
        title,
        posterPath,
        currentSeason,
        currentEpisode,
        totalSeasons,
        totalEpisodes,
        lastPositionSeconds,
        totalDurationSeconds,
        progressPercent,
        lastWatchedAt,
        createdAt,
        isCompleted,
        episodesJson
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'watch_histories';
  @override
  VerificationContext validateIntegrity(
      Insertable<WatchHistoryTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('tmdb_id')) {
      context.handle(_tmdbIdMeta,
          tmdbId.isAcceptableOrUnknown(data['tmdb_id']!, _tmdbIdMeta));
    } else if (isInserting) {
      context.missing(_tmdbIdMeta);
    }
    if (data.containsKey('media_type')) {
      context.handle(_mediaTypeMeta,
          mediaType.isAcceptableOrUnknown(data['media_type']!, _mediaTypeMeta));
    } else if (isInserting) {
      context.missing(_mediaTypeMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('poster_path')) {
      context.handle(
          _posterPathMeta,
          posterPath.isAcceptableOrUnknown(
              data['poster_path']!, _posterPathMeta));
    }
    if (data.containsKey('current_season')) {
      context.handle(
          _currentSeasonMeta,
          currentSeason.isAcceptableOrUnknown(
              data['current_season']!, _currentSeasonMeta));
    } else if (isInserting) {
      context.missing(_currentSeasonMeta);
    }
    if (data.containsKey('current_episode')) {
      context.handle(
          _currentEpisodeMeta,
          currentEpisode.isAcceptableOrUnknown(
              data['current_episode']!, _currentEpisodeMeta));
    } else if (isInserting) {
      context.missing(_currentEpisodeMeta);
    }
    if (data.containsKey('total_seasons')) {
      context.handle(
          _totalSeasonsMeta,
          totalSeasons.isAcceptableOrUnknown(
              data['total_seasons']!, _totalSeasonsMeta));
    } else if (isInserting) {
      context.missing(_totalSeasonsMeta);
    }
    if (data.containsKey('total_episodes')) {
      context.handle(
          _totalEpisodesMeta,
          totalEpisodes.isAcceptableOrUnknown(
              data['total_episodes']!, _totalEpisodesMeta));
    }
    if (data.containsKey('last_position_seconds')) {
      context.handle(
          _lastPositionSecondsMeta,
          lastPositionSeconds.isAcceptableOrUnknown(
              data['last_position_seconds']!, _lastPositionSecondsMeta));
    } else if (isInserting) {
      context.missing(_lastPositionSecondsMeta);
    }
    if (data.containsKey('total_duration_seconds')) {
      context.handle(
          _totalDurationSecondsMeta,
          totalDurationSeconds.isAcceptableOrUnknown(
              data['total_duration_seconds']!, _totalDurationSecondsMeta));
    } else if (isInserting) {
      context.missing(_totalDurationSecondsMeta);
    }
    if (data.containsKey('progress_percent')) {
      context.handle(
          _progressPercentMeta,
          progressPercent.isAcceptableOrUnknown(
              data['progress_percent']!, _progressPercentMeta));
    } else if (isInserting) {
      context.missing(_progressPercentMeta);
    }
    if (data.containsKey('last_watched_at')) {
      context.handle(
          _lastWatchedAtMeta,
          lastWatchedAt.isAcceptableOrUnknown(
              data['last_watched_at']!, _lastWatchedAtMeta));
    } else if (isInserting) {
      context.missing(_lastWatchedAtMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(_createdAtMeta,
          createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta));
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('is_completed')) {
      context.handle(
          _isCompletedMeta,
          isCompleted.isAcceptableOrUnknown(
              data['is_completed']!, _isCompletedMeta));
    } else if (isInserting) {
      context.missing(_isCompletedMeta);
    }
    if (data.containsKey('episodes_json')) {
      context.handle(
          _episodesJsonMeta,
          episodesJson.isAcceptableOrUnknown(
              data['episodes_json']!, _episodesJsonMeta));
    } else if (isInserting) {
      context.missing(_episodesJsonMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WatchHistoryTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WatchHistoryTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      tmdbId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}tmdb_id'])!,
      mediaType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}media_type'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      posterPath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}poster_path']),
      currentSeason: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}current_season'])!,
      currentEpisode: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}current_episode'])!,
      totalSeasons: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}total_seasons'])!,
      totalEpisodes: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}total_episodes']),
      lastPositionSeconds: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}last_position_seconds'])!,
      totalDurationSeconds: attachedDatabase.typeMapping.read(
          DriftSqlType.int, data['${effectivePrefix}total_duration_seconds'])!,
      progressPercent: attachedDatabase.typeMapping.read(
          DriftSqlType.double, data['${effectivePrefix}progress_percent'])!,
      lastWatchedAt: attachedDatabase.typeMapping.read(
          DriftSqlType.dateTime, data['${effectivePrefix}last_watched_at'])!,
      createdAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}created_at'])!,
      isCompleted: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_completed'])!,
      episodesJson: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}episodes_json'])!,
    );
  }

  @override
  $WatchHistoriesTable createAlias(String alias) {
    return $WatchHistoriesTable(attachedDatabase, alias);
  }
}

class WatchHistoryTableData extends DataClass
    implements Insertable<WatchHistoryTableData> {
  final String id;
  final int tmdbId;
  final String mediaType;
  final String title;
  final String? posterPath;
  final int currentSeason;
  final int currentEpisode;
  final int totalSeasons;
  final int? totalEpisodes;
  final int lastPositionSeconds;
  final int totalDurationSeconds;
  final double progressPercent;
  final DateTime lastWatchedAt;
  final DateTime createdAt;
  final bool isCompleted;
  final String episodesJson;
  const WatchHistoryTableData(
      {required this.id,
      required this.tmdbId,
      required this.mediaType,
      required this.title,
      this.posterPath,
      required this.currentSeason,
      required this.currentEpisode,
      required this.totalSeasons,
      this.totalEpisodes,
      required this.lastPositionSeconds,
      required this.totalDurationSeconds,
      required this.progressPercent,
      required this.lastWatchedAt,
      required this.createdAt,
      required this.isCompleted,
      required this.episodesJson});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['tmdb_id'] = Variable<int>(tmdbId);
    map['media_type'] = Variable<String>(mediaType);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || posterPath != null) {
      map['poster_path'] = Variable<String>(posterPath);
    }
    map['current_season'] = Variable<int>(currentSeason);
    map['current_episode'] = Variable<int>(currentEpisode);
    map['total_seasons'] = Variable<int>(totalSeasons);
    if (!nullToAbsent || totalEpisodes != null) {
      map['total_episodes'] = Variable<int>(totalEpisodes);
    }
    map['last_position_seconds'] = Variable<int>(lastPositionSeconds);
    map['total_duration_seconds'] = Variable<int>(totalDurationSeconds);
    map['progress_percent'] = Variable<double>(progressPercent);
    map['last_watched_at'] = Variable<DateTime>(lastWatchedAt);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['is_completed'] = Variable<bool>(isCompleted);
    map['episodes_json'] = Variable<String>(episodesJson);
    return map;
  }

  WatchHistoriesCompanion toCompanion(bool nullToAbsent) {
    return WatchHistoriesCompanion(
      id: Value(id),
      tmdbId: Value(tmdbId),
      mediaType: Value(mediaType),
      title: Value(title),
      posterPath: posterPath == null && nullToAbsent
          ? const Value.absent()
          : Value(posterPath),
      currentSeason: Value(currentSeason),
      currentEpisode: Value(currentEpisode),
      totalSeasons: Value(totalSeasons),
      totalEpisodes: totalEpisodes == null && nullToAbsent
          ? const Value.absent()
          : Value(totalEpisodes),
      lastPositionSeconds: Value(lastPositionSeconds),
      totalDurationSeconds: Value(totalDurationSeconds),
      progressPercent: Value(progressPercent),
      lastWatchedAt: Value(lastWatchedAt),
      createdAt: Value(createdAt),
      isCompleted: Value(isCompleted),
      episodesJson: Value(episodesJson),
    );
  }

  factory WatchHistoryTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WatchHistoryTableData(
      id: serializer.fromJson<String>(json['id']),
      tmdbId: serializer.fromJson<int>(json['tmdbId']),
      mediaType: serializer.fromJson<String>(json['mediaType']),
      title: serializer.fromJson<String>(json['title']),
      posterPath: serializer.fromJson<String?>(json['posterPath']),
      currentSeason: serializer.fromJson<int>(json['currentSeason']),
      currentEpisode: serializer.fromJson<int>(json['currentEpisode']),
      totalSeasons: serializer.fromJson<int>(json['totalSeasons']),
      totalEpisodes: serializer.fromJson<int?>(json['totalEpisodes']),
      lastPositionSeconds:
          serializer.fromJson<int>(json['lastPositionSeconds']),
      totalDurationSeconds:
          serializer.fromJson<int>(json['totalDurationSeconds']),
      progressPercent: serializer.fromJson<double>(json['progressPercent']),
      lastWatchedAt: serializer.fromJson<DateTime>(json['lastWatchedAt']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      isCompleted: serializer.fromJson<bool>(json['isCompleted']),
      episodesJson: serializer.fromJson<String>(json['episodesJson']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'tmdbId': serializer.toJson<int>(tmdbId),
      'mediaType': serializer.toJson<String>(mediaType),
      'title': serializer.toJson<String>(title),
      'posterPath': serializer.toJson<String?>(posterPath),
      'currentSeason': serializer.toJson<int>(currentSeason),
      'currentEpisode': serializer.toJson<int>(currentEpisode),
      'totalSeasons': serializer.toJson<int>(totalSeasons),
      'totalEpisodes': serializer.toJson<int?>(totalEpisodes),
      'lastPositionSeconds': serializer.toJson<int>(lastPositionSeconds),
      'totalDurationSeconds': serializer.toJson<int>(totalDurationSeconds),
      'progressPercent': serializer.toJson<double>(progressPercent),
      'lastWatchedAt': serializer.toJson<DateTime>(lastWatchedAt),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'isCompleted': serializer.toJson<bool>(isCompleted),
      'episodesJson': serializer.toJson<String>(episodesJson),
    };
  }

  WatchHistoryTableData copyWith(
          {String? id,
          int? tmdbId,
          String? mediaType,
          String? title,
          Value<String?> posterPath = const Value.absent(),
          int? currentSeason,
          int? currentEpisode,
          int? totalSeasons,
          Value<int?> totalEpisodes = const Value.absent(),
          int? lastPositionSeconds,
          int? totalDurationSeconds,
          double? progressPercent,
          DateTime? lastWatchedAt,
          DateTime? createdAt,
          bool? isCompleted,
          String? episodesJson}) =>
      WatchHistoryTableData(
        id: id ?? this.id,
        tmdbId: tmdbId ?? this.tmdbId,
        mediaType: mediaType ?? this.mediaType,
        title: title ?? this.title,
        posterPath: posterPath.present ? posterPath.value : this.posterPath,
        currentSeason: currentSeason ?? this.currentSeason,
        currentEpisode: currentEpisode ?? this.currentEpisode,
        totalSeasons: totalSeasons ?? this.totalSeasons,
        totalEpisodes:
            totalEpisodes.present ? totalEpisodes.value : this.totalEpisodes,
        lastPositionSeconds: lastPositionSeconds ?? this.lastPositionSeconds,
        totalDurationSeconds: totalDurationSeconds ?? this.totalDurationSeconds,
        progressPercent: progressPercent ?? this.progressPercent,
        lastWatchedAt: lastWatchedAt ?? this.lastWatchedAt,
        createdAt: createdAt ?? this.createdAt,
        isCompleted: isCompleted ?? this.isCompleted,
        episodesJson: episodesJson ?? this.episodesJson,
      );
  WatchHistoryTableData copyWithCompanion(WatchHistoriesCompanion data) {
    return WatchHistoryTableData(
      id: data.id.present ? data.id.value : this.id,
      tmdbId: data.tmdbId.present ? data.tmdbId.value : this.tmdbId,
      mediaType: data.mediaType.present ? data.mediaType.value : this.mediaType,
      title: data.title.present ? data.title.value : this.title,
      posterPath:
          data.posterPath.present ? data.posterPath.value : this.posterPath,
      currentSeason: data.currentSeason.present
          ? data.currentSeason.value
          : this.currentSeason,
      currentEpisode: data.currentEpisode.present
          ? data.currentEpisode.value
          : this.currentEpisode,
      totalSeasons: data.totalSeasons.present
          ? data.totalSeasons.value
          : this.totalSeasons,
      totalEpisodes: data.totalEpisodes.present
          ? data.totalEpisodes.value
          : this.totalEpisodes,
      lastPositionSeconds: data.lastPositionSeconds.present
          ? data.lastPositionSeconds.value
          : this.lastPositionSeconds,
      totalDurationSeconds: data.totalDurationSeconds.present
          ? data.totalDurationSeconds.value
          : this.totalDurationSeconds,
      progressPercent: data.progressPercent.present
          ? data.progressPercent.value
          : this.progressPercent,
      lastWatchedAt: data.lastWatchedAt.present
          ? data.lastWatchedAt.value
          : this.lastWatchedAt,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      isCompleted:
          data.isCompleted.present ? data.isCompleted.value : this.isCompleted,
      episodesJson: data.episodesJson.present
          ? data.episodesJson.value
          : this.episodesJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WatchHistoryTableData(')
          ..write('id: $id, ')
          ..write('tmdbId: $tmdbId, ')
          ..write('mediaType: $mediaType, ')
          ..write('title: $title, ')
          ..write('posterPath: $posterPath, ')
          ..write('currentSeason: $currentSeason, ')
          ..write('currentEpisode: $currentEpisode, ')
          ..write('totalSeasons: $totalSeasons, ')
          ..write('totalEpisodes: $totalEpisodes, ')
          ..write('lastPositionSeconds: $lastPositionSeconds, ')
          ..write('totalDurationSeconds: $totalDurationSeconds, ')
          ..write('progressPercent: $progressPercent, ')
          ..write('lastWatchedAt: $lastWatchedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('episodesJson: $episodesJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      id,
      tmdbId,
      mediaType,
      title,
      posterPath,
      currentSeason,
      currentEpisode,
      totalSeasons,
      totalEpisodes,
      lastPositionSeconds,
      totalDurationSeconds,
      progressPercent,
      lastWatchedAt,
      createdAt,
      isCompleted,
      episodesJson);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WatchHistoryTableData &&
          other.id == this.id &&
          other.tmdbId == this.tmdbId &&
          other.mediaType == this.mediaType &&
          other.title == this.title &&
          other.posterPath == this.posterPath &&
          other.currentSeason == this.currentSeason &&
          other.currentEpisode == this.currentEpisode &&
          other.totalSeasons == this.totalSeasons &&
          other.totalEpisodes == this.totalEpisodes &&
          other.lastPositionSeconds == this.lastPositionSeconds &&
          other.totalDurationSeconds == this.totalDurationSeconds &&
          other.progressPercent == this.progressPercent &&
          other.lastWatchedAt == this.lastWatchedAt &&
          other.createdAt == this.createdAt &&
          other.isCompleted == this.isCompleted &&
          other.episodesJson == this.episodesJson);
}

class WatchHistoriesCompanion extends UpdateCompanion<WatchHistoryTableData> {
  final Value<String> id;
  final Value<int> tmdbId;
  final Value<String> mediaType;
  final Value<String> title;
  final Value<String?> posterPath;
  final Value<int> currentSeason;
  final Value<int> currentEpisode;
  final Value<int> totalSeasons;
  final Value<int?> totalEpisodes;
  final Value<int> lastPositionSeconds;
  final Value<int> totalDurationSeconds;
  final Value<double> progressPercent;
  final Value<DateTime> lastWatchedAt;
  final Value<DateTime> createdAt;
  final Value<bool> isCompleted;
  final Value<String> episodesJson;
  final Value<int> rowid;
  const WatchHistoriesCompanion({
    this.id = const Value.absent(),
    this.tmdbId = const Value.absent(),
    this.mediaType = const Value.absent(),
    this.title = const Value.absent(),
    this.posterPath = const Value.absent(),
    this.currentSeason = const Value.absent(),
    this.currentEpisode = const Value.absent(),
    this.totalSeasons = const Value.absent(),
    this.totalEpisodes = const Value.absent(),
    this.lastPositionSeconds = const Value.absent(),
    this.totalDurationSeconds = const Value.absent(),
    this.progressPercent = const Value.absent(),
    this.lastWatchedAt = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.isCompleted = const Value.absent(),
    this.episodesJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WatchHistoriesCompanion.insert({
    required String id,
    required int tmdbId,
    required String mediaType,
    required String title,
    this.posterPath = const Value.absent(),
    required int currentSeason,
    required int currentEpisode,
    required int totalSeasons,
    this.totalEpisodes = const Value.absent(),
    required int lastPositionSeconds,
    required int totalDurationSeconds,
    required double progressPercent,
    required DateTime lastWatchedAt,
    required DateTime createdAt,
    required bool isCompleted,
    required String episodesJson,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        tmdbId = Value(tmdbId),
        mediaType = Value(mediaType),
        title = Value(title),
        currentSeason = Value(currentSeason),
        currentEpisode = Value(currentEpisode),
        totalSeasons = Value(totalSeasons),
        lastPositionSeconds = Value(lastPositionSeconds),
        totalDurationSeconds = Value(totalDurationSeconds),
        progressPercent = Value(progressPercent),
        lastWatchedAt = Value(lastWatchedAt),
        createdAt = Value(createdAt),
        isCompleted = Value(isCompleted),
        episodesJson = Value(episodesJson);
  static Insertable<WatchHistoryTableData> custom({
    Expression<String>? id,
    Expression<int>? tmdbId,
    Expression<String>? mediaType,
    Expression<String>? title,
    Expression<String>? posterPath,
    Expression<int>? currentSeason,
    Expression<int>? currentEpisode,
    Expression<int>? totalSeasons,
    Expression<int>? totalEpisodes,
    Expression<int>? lastPositionSeconds,
    Expression<int>? totalDurationSeconds,
    Expression<double>? progressPercent,
    Expression<DateTime>? lastWatchedAt,
    Expression<DateTime>? createdAt,
    Expression<bool>? isCompleted,
    Expression<String>? episodesJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (tmdbId != null) 'tmdb_id': tmdbId,
      if (mediaType != null) 'media_type': mediaType,
      if (title != null) 'title': title,
      if (posterPath != null) 'poster_path': posterPath,
      if (currentSeason != null) 'current_season': currentSeason,
      if (currentEpisode != null) 'current_episode': currentEpisode,
      if (totalSeasons != null) 'total_seasons': totalSeasons,
      if (totalEpisodes != null) 'total_episodes': totalEpisodes,
      if (lastPositionSeconds != null)
        'last_position_seconds': lastPositionSeconds,
      if (totalDurationSeconds != null)
        'total_duration_seconds': totalDurationSeconds,
      if (progressPercent != null) 'progress_percent': progressPercent,
      if (lastWatchedAt != null) 'last_watched_at': lastWatchedAt,
      if (createdAt != null) 'created_at': createdAt,
      if (isCompleted != null) 'is_completed': isCompleted,
      if (episodesJson != null) 'episodes_json': episodesJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WatchHistoriesCompanion copyWith(
      {Value<String>? id,
      Value<int>? tmdbId,
      Value<String>? mediaType,
      Value<String>? title,
      Value<String?>? posterPath,
      Value<int>? currentSeason,
      Value<int>? currentEpisode,
      Value<int>? totalSeasons,
      Value<int?>? totalEpisodes,
      Value<int>? lastPositionSeconds,
      Value<int>? totalDurationSeconds,
      Value<double>? progressPercent,
      Value<DateTime>? lastWatchedAt,
      Value<DateTime>? createdAt,
      Value<bool>? isCompleted,
      Value<String>? episodesJson,
      Value<int>? rowid}) {
    return WatchHistoriesCompanion(
      id: id ?? this.id,
      tmdbId: tmdbId ?? this.tmdbId,
      mediaType: mediaType ?? this.mediaType,
      title: title ?? this.title,
      posterPath: posterPath ?? this.posterPath,
      currentSeason: currentSeason ?? this.currentSeason,
      currentEpisode: currentEpisode ?? this.currentEpisode,
      totalSeasons: totalSeasons ?? this.totalSeasons,
      totalEpisodes: totalEpisodes ?? this.totalEpisodes,
      lastPositionSeconds: lastPositionSeconds ?? this.lastPositionSeconds,
      totalDurationSeconds: totalDurationSeconds ?? this.totalDurationSeconds,
      progressPercent: progressPercent ?? this.progressPercent,
      lastWatchedAt: lastWatchedAt ?? this.lastWatchedAt,
      createdAt: createdAt ?? this.createdAt,
      isCompleted: isCompleted ?? this.isCompleted,
      episodesJson: episodesJson ?? this.episodesJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (tmdbId.present) {
      map['tmdb_id'] = Variable<int>(tmdbId.value);
    }
    if (mediaType.present) {
      map['media_type'] = Variable<String>(mediaType.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (posterPath.present) {
      map['poster_path'] = Variable<String>(posterPath.value);
    }
    if (currentSeason.present) {
      map['current_season'] = Variable<int>(currentSeason.value);
    }
    if (currentEpisode.present) {
      map['current_episode'] = Variable<int>(currentEpisode.value);
    }
    if (totalSeasons.present) {
      map['total_seasons'] = Variable<int>(totalSeasons.value);
    }
    if (totalEpisodes.present) {
      map['total_episodes'] = Variable<int>(totalEpisodes.value);
    }
    if (lastPositionSeconds.present) {
      map['last_position_seconds'] = Variable<int>(lastPositionSeconds.value);
    }
    if (totalDurationSeconds.present) {
      map['total_duration_seconds'] = Variable<int>(totalDurationSeconds.value);
    }
    if (progressPercent.present) {
      map['progress_percent'] = Variable<double>(progressPercent.value);
    }
    if (lastWatchedAt.present) {
      map['last_watched_at'] = Variable<DateTime>(lastWatchedAt.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (isCompleted.present) {
      map['is_completed'] = Variable<bool>(isCompleted.value);
    }
    if (episodesJson.present) {
      map['episodes_json'] = Variable<String>(episodesJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WatchHistoriesCompanion(')
          ..write('id: $id, ')
          ..write('tmdbId: $tmdbId, ')
          ..write('mediaType: $mediaType, ')
          ..write('title: $title, ')
          ..write('posterPath: $posterPath, ')
          ..write('currentSeason: $currentSeason, ')
          ..write('currentEpisode: $currentEpisode, ')
          ..write('totalSeasons: $totalSeasons, ')
          ..write('totalEpisodes: $totalEpisodes, ')
          ..write('lastPositionSeconds: $lastPositionSeconds, ')
          ..write('totalDurationSeconds: $totalDurationSeconds, ')
          ..write('progressPercent: $progressPercent, ')
          ..write('lastWatchedAt: $lastWatchedAt, ')
          ..write('createdAt: $createdAt, ')
          ..write('isCompleted: $isCompleted, ')
          ..write('episodesJson: $episodesJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WatchlistItemsTable extends WatchlistItems
    with TableInfo<$WatchlistItemsTable, WatchlistItemTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WatchlistItemsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
      'id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _posterPathMeta =
      const VerificationMeta('posterPath');
  @override
  late final GeneratedColumn<String> posterPath = GeneratedColumn<String>(
      'poster_path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _backdropPathMeta =
      const VerificationMeta('backdropPath');
  @override
  late final GeneratedColumn<String> backdropPath = GeneratedColumn<String>(
      'backdrop_path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _mediaTypeMeta =
      const VerificationMeta('mediaType');
  @override
  late final GeneratedColumn<String> mediaType = GeneratedColumn<String>(
      'media_type', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _addedAtMeta =
      const VerificationMeta('addedAt');
  @override
  late final GeneratedColumn<DateTime> addedAt = GeneratedColumn<DateTime>(
      'added_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _voteAverageMeta =
      const VerificationMeta('voteAverage');
  @override
  late final GeneratedColumn<double> voteAverage = GeneratedColumn<double>(
      'vote_average', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _releaseDateMeta =
      const VerificationMeta('releaseDate');
  @override
  late final GeneratedColumn<String> releaseDate = GeneratedColumn<String>(
      'release_date', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _overviewMeta =
      const VerificationMeta('overview');
  @override
  late final GeneratedColumn<String> overview = GeneratedColumn<String>(
      'overview', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _pendingSyncMeta =
      const VerificationMeta('pendingSync');
  @override
  late final GeneratedColumn<bool> pendingSync = GeneratedColumn<bool>(
      'pending_sync', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("pending_sync" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns => [
        id,
        title,
        posterPath,
        backdropPath,
        mediaType,
        addedAt,
        voteAverage,
        releaseDate,
        overview,
        pendingSync
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'watchlist_items';
  @override
  VerificationContext validateIntegrity(
      Insertable<WatchlistItemTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('poster_path')) {
      context.handle(
          _posterPathMeta,
          posterPath.isAcceptableOrUnknown(
              data['poster_path']!, _posterPathMeta));
    }
    if (data.containsKey('backdrop_path')) {
      context.handle(
          _backdropPathMeta,
          backdropPath.isAcceptableOrUnknown(
              data['backdrop_path']!, _backdropPathMeta));
    }
    if (data.containsKey('media_type')) {
      context.handle(_mediaTypeMeta,
          mediaType.isAcceptableOrUnknown(data['media_type']!, _mediaTypeMeta));
    } else if (isInserting) {
      context.missing(_mediaTypeMeta);
    }
    if (data.containsKey('added_at')) {
      context.handle(_addedAtMeta,
          addedAt.isAcceptableOrUnknown(data['added_at']!, _addedAtMeta));
    } else if (isInserting) {
      context.missing(_addedAtMeta);
    }
    if (data.containsKey('vote_average')) {
      context.handle(
          _voteAverageMeta,
          voteAverage.isAcceptableOrUnknown(
              data['vote_average']!, _voteAverageMeta));
    }
    if (data.containsKey('release_date')) {
      context.handle(
          _releaseDateMeta,
          releaseDate.isAcceptableOrUnknown(
              data['release_date']!, _releaseDateMeta));
    }
    if (data.containsKey('overview')) {
      context.handle(_overviewMeta,
          overview.isAcceptableOrUnknown(data['overview']!, _overviewMeta));
    }
    if (data.containsKey('pending_sync')) {
      context.handle(
          _pendingSyncMeta,
          pendingSync.isAcceptableOrUnknown(
              data['pending_sync']!, _pendingSyncMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  WatchlistItemTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WatchlistItemTableData(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}id'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      posterPath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}poster_path']),
      backdropPath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}backdrop_path']),
      mediaType: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}media_type'])!,
      addedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}added_at'])!,
      voteAverage: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}vote_average']),
      releaseDate: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}release_date']),
      overview: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}overview']),
      pendingSync: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}pending_sync'])!,
    );
  }

  @override
  $WatchlistItemsTable createAlias(String alias) {
    return $WatchlistItemsTable(attachedDatabase, alias);
  }
}

class WatchlistItemTableData extends DataClass
    implements Insertable<WatchlistItemTableData> {
  final int id;
  final String title;
  final String? posterPath;
  final String? backdropPath;
  final String mediaType;
  final DateTime addedAt;
  final double? voteAverage;
  final String? releaseDate;
  final String? overview;
  final bool pendingSync;
  const WatchlistItemTableData(
      {required this.id,
      required this.title,
      this.posterPath,
      this.backdropPath,
      required this.mediaType,
      required this.addedAt,
      this.voteAverage,
      this.releaseDate,
      this.overview,
      required this.pendingSync});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['title'] = Variable<String>(title);
    if (!nullToAbsent || posterPath != null) {
      map['poster_path'] = Variable<String>(posterPath);
    }
    if (!nullToAbsent || backdropPath != null) {
      map['backdrop_path'] = Variable<String>(backdropPath);
    }
    map['media_type'] = Variable<String>(mediaType);
    map['added_at'] = Variable<DateTime>(addedAt);
    if (!nullToAbsent || voteAverage != null) {
      map['vote_average'] = Variable<double>(voteAverage);
    }
    if (!nullToAbsent || releaseDate != null) {
      map['release_date'] = Variable<String>(releaseDate);
    }
    if (!nullToAbsent || overview != null) {
      map['overview'] = Variable<String>(overview);
    }
    map['pending_sync'] = Variable<bool>(pendingSync);
    return map;
  }

  WatchlistItemsCompanion toCompanion(bool nullToAbsent) {
    return WatchlistItemsCompanion(
      id: Value(id),
      title: Value(title),
      posterPath: posterPath == null && nullToAbsent
          ? const Value.absent()
          : Value(posterPath),
      backdropPath: backdropPath == null && nullToAbsent
          ? const Value.absent()
          : Value(backdropPath),
      mediaType: Value(mediaType),
      addedAt: Value(addedAt),
      voteAverage: voteAverage == null && nullToAbsent
          ? const Value.absent()
          : Value(voteAverage),
      releaseDate: releaseDate == null && nullToAbsent
          ? const Value.absent()
          : Value(releaseDate),
      overview: overview == null && nullToAbsent
          ? const Value.absent()
          : Value(overview),
      pendingSync: Value(pendingSync),
    );
  }

  factory WatchlistItemTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WatchlistItemTableData(
      id: serializer.fromJson<int>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      posterPath: serializer.fromJson<String?>(json['posterPath']),
      backdropPath: serializer.fromJson<String?>(json['backdropPath']),
      mediaType: serializer.fromJson<String>(json['mediaType']),
      addedAt: serializer.fromJson<DateTime>(json['addedAt']),
      voteAverage: serializer.fromJson<double?>(json['voteAverage']),
      releaseDate: serializer.fromJson<String?>(json['releaseDate']),
      overview: serializer.fromJson<String?>(json['overview']),
      pendingSync: serializer.fromJson<bool>(json['pendingSync']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'title': serializer.toJson<String>(title),
      'posterPath': serializer.toJson<String?>(posterPath),
      'backdropPath': serializer.toJson<String?>(backdropPath),
      'mediaType': serializer.toJson<String>(mediaType),
      'addedAt': serializer.toJson<DateTime>(addedAt),
      'voteAverage': serializer.toJson<double?>(voteAverage),
      'releaseDate': serializer.toJson<String?>(releaseDate),
      'overview': serializer.toJson<String?>(overview),
      'pendingSync': serializer.toJson<bool>(pendingSync),
    };
  }

  WatchlistItemTableData copyWith(
          {int? id,
          String? title,
          Value<String?> posterPath = const Value.absent(),
          Value<String?> backdropPath = const Value.absent(),
          String? mediaType,
          DateTime? addedAt,
          Value<double?> voteAverage = const Value.absent(),
          Value<String?> releaseDate = const Value.absent(),
          Value<String?> overview = const Value.absent(),
          bool? pendingSync}) =>
      WatchlistItemTableData(
        id: id ?? this.id,
        title: title ?? this.title,
        posterPath: posterPath.present ? posterPath.value : this.posterPath,
        backdropPath:
            backdropPath.present ? backdropPath.value : this.backdropPath,
        mediaType: mediaType ?? this.mediaType,
        addedAt: addedAt ?? this.addedAt,
        voteAverage: voteAverage.present ? voteAverage.value : this.voteAverage,
        releaseDate: releaseDate.present ? releaseDate.value : this.releaseDate,
        overview: overview.present ? overview.value : this.overview,
        pendingSync: pendingSync ?? this.pendingSync,
      );
  WatchlistItemTableData copyWithCompanion(WatchlistItemsCompanion data) {
    return WatchlistItemTableData(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      posterPath:
          data.posterPath.present ? data.posterPath.value : this.posterPath,
      backdropPath: data.backdropPath.present
          ? data.backdropPath.value
          : this.backdropPath,
      mediaType: data.mediaType.present ? data.mediaType.value : this.mediaType,
      addedAt: data.addedAt.present ? data.addedAt.value : this.addedAt,
      voteAverage:
          data.voteAverage.present ? data.voteAverage.value : this.voteAverage,
      releaseDate:
          data.releaseDate.present ? data.releaseDate.value : this.releaseDate,
      overview: data.overview.present ? data.overview.value : this.overview,
      pendingSync:
          data.pendingSync.present ? data.pendingSync.value : this.pendingSync,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WatchlistItemTableData(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('posterPath: $posterPath, ')
          ..write('backdropPath: $backdropPath, ')
          ..write('mediaType: $mediaType, ')
          ..write('addedAt: $addedAt, ')
          ..write('voteAverage: $voteAverage, ')
          ..write('releaseDate: $releaseDate, ')
          ..write('overview: $overview, ')
          ..write('pendingSync: $pendingSync')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, title, posterPath, backdropPath,
      mediaType, addedAt, voteAverage, releaseDate, overview, pendingSync);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WatchlistItemTableData &&
          other.id == this.id &&
          other.title == this.title &&
          other.posterPath == this.posterPath &&
          other.backdropPath == this.backdropPath &&
          other.mediaType == this.mediaType &&
          other.addedAt == this.addedAt &&
          other.voteAverage == this.voteAverage &&
          other.releaseDate == this.releaseDate &&
          other.overview == this.overview &&
          other.pendingSync == this.pendingSync);
}

class WatchlistItemsCompanion extends UpdateCompanion<WatchlistItemTableData> {
  final Value<int> id;
  final Value<String> title;
  final Value<String?> posterPath;
  final Value<String?> backdropPath;
  final Value<String> mediaType;
  final Value<DateTime> addedAt;
  final Value<double?> voteAverage;
  final Value<String?> releaseDate;
  final Value<String?> overview;
  final Value<bool> pendingSync;
  const WatchlistItemsCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.posterPath = const Value.absent(),
    this.backdropPath = const Value.absent(),
    this.mediaType = const Value.absent(),
    this.addedAt = const Value.absent(),
    this.voteAverage = const Value.absent(),
    this.releaseDate = const Value.absent(),
    this.overview = const Value.absent(),
    this.pendingSync = const Value.absent(),
  });
  WatchlistItemsCompanion.insert({
    this.id = const Value.absent(),
    required String title,
    this.posterPath = const Value.absent(),
    this.backdropPath = const Value.absent(),
    required String mediaType,
    required DateTime addedAt,
    this.voteAverage = const Value.absent(),
    this.releaseDate = const Value.absent(),
    this.overview = const Value.absent(),
    this.pendingSync = const Value.absent(),
  })  : title = Value(title),
        mediaType = Value(mediaType),
        addedAt = Value(addedAt);
  static Insertable<WatchlistItemTableData> custom({
    Expression<int>? id,
    Expression<String>? title,
    Expression<String>? posterPath,
    Expression<String>? backdropPath,
    Expression<String>? mediaType,
    Expression<DateTime>? addedAt,
    Expression<double>? voteAverage,
    Expression<String>? releaseDate,
    Expression<String>? overview,
    Expression<bool>? pendingSync,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (posterPath != null) 'poster_path': posterPath,
      if (backdropPath != null) 'backdrop_path': backdropPath,
      if (mediaType != null) 'media_type': mediaType,
      if (addedAt != null) 'added_at': addedAt,
      if (voteAverage != null) 'vote_average': voteAverage,
      if (releaseDate != null) 'release_date': releaseDate,
      if (overview != null) 'overview': overview,
      if (pendingSync != null) 'pending_sync': pendingSync,
    });
  }

  WatchlistItemsCompanion copyWith(
      {Value<int>? id,
      Value<String>? title,
      Value<String?>? posterPath,
      Value<String?>? backdropPath,
      Value<String>? mediaType,
      Value<DateTime>? addedAt,
      Value<double?>? voteAverage,
      Value<String?>? releaseDate,
      Value<String?>? overview,
      Value<bool>? pendingSync}) {
    return WatchlistItemsCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      posterPath: posterPath ?? this.posterPath,
      backdropPath: backdropPath ?? this.backdropPath,
      mediaType: mediaType ?? this.mediaType,
      addedAt: addedAt ?? this.addedAt,
      voteAverage: voteAverage ?? this.voteAverage,
      releaseDate: releaseDate ?? this.releaseDate,
      overview: overview ?? this.overview,
      pendingSync: pendingSync ?? this.pendingSync,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (posterPath.present) {
      map['poster_path'] = Variable<String>(posterPath.value);
    }
    if (backdropPath.present) {
      map['backdrop_path'] = Variable<String>(backdropPath.value);
    }
    if (mediaType.present) {
      map['media_type'] = Variable<String>(mediaType.value);
    }
    if (addedAt.present) {
      map['added_at'] = Variable<DateTime>(addedAt.value);
    }
    if (voteAverage.present) {
      map['vote_average'] = Variable<double>(voteAverage.value);
    }
    if (releaseDate.present) {
      map['release_date'] = Variable<String>(releaseDate.value);
    }
    if (overview.present) {
      map['overview'] = Variable<String>(overview.value);
    }
    if (pendingSync.present) {
      map['pending_sync'] = Variable<bool>(pendingSync.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WatchlistItemsCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('posterPath: $posterPath, ')
          ..write('backdropPath: $backdropPath, ')
          ..write('mediaType: $mediaType, ')
          ..write('addedAt: $addedAt, ')
          ..write('voteAverage: $voteAverage, ')
          ..write('releaseDate: $releaseDate, ')
          ..write('overview: $overview, ')
          ..write('pendingSync: $pendingSync')
          ..write(')'))
        .toString();
  }
}

class $WatchlistSyncQueueTable extends WatchlistSyncQueue
    with TableInfo<$WatchlistSyncQueueTable, WatchlistSyncQueueData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WatchlistSyncQueueTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _mediaIdMeta =
      const VerificationMeta('mediaId');
  @override
  late final GeneratedColumn<int> mediaId = GeneratedColumn<int>(
      'media_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
      'status', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _progressMeta =
      const VerificationMeta('progress');
  @override
  late final GeneratedColumn<int> progress = GeneratedColumn<int>(
      'progress', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _scoreMeta = const VerificationMeta('score');
  @override
  late final GeneratedColumn<double> score = GeneratedColumn<double>(
      'score', aliasedName, true,
      type: DriftSqlType.double, requiredDuringInsert: false);
  static const VerificationMeta _pendingSyncMeta =
      const VerificationMeta('pendingSync');
  @override
  late final GeneratedColumn<bool> pendingSync = GeneratedColumn<bool>(
      'pending_sync', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'CHECK ("pending_sync" IN (0, 1))'),
      defaultValue: const Constant(true));
  @override
  List<GeneratedColumn> get $columns =>
      [mediaId, status, progress, score, pendingSync];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'watchlist_sync_queue';
  @override
  VerificationContext validateIntegrity(
      Insertable<WatchlistSyncQueueData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('media_id')) {
      context.handle(_mediaIdMeta,
          mediaId.isAcceptableOrUnknown(data['media_id']!, _mediaIdMeta));
    }
    if (data.containsKey('status')) {
      context.handle(_statusMeta,
          status.isAcceptableOrUnknown(data['status']!, _statusMeta));
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('progress')) {
      context.handle(_progressMeta,
          progress.isAcceptableOrUnknown(data['progress']!, _progressMeta));
    } else if (isInserting) {
      context.missing(_progressMeta);
    }
    if (data.containsKey('score')) {
      context.handle(
          _scoreMeta, score.isAcceptableOrUnknown(data['score']!, _scoreMeta));
    }
    if (data.containsKey('pending_sync')) {
      context.handle(
          _pendingSyncMeta,
          pendingSync.isAcceptableOrUnknown(
              data['pending_sync']!, _pendingSyncMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {mediaId};
  @override
  WatchlistSyncQueueData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WatchlistSyncQueueData(
      mediaId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}media_id'])!,
      status: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}status'])!,
      progress: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}progress'])!,
      score: attachedDatabase.typeMapping
          .read(DriftSqlType.double, data['${effectivePrefix}score']),
      pendingSync: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}pending_sync'])!,
    );
  }

  @override
  $WatchlistSyncQueueTable createAlias(String alias) {
    return $WatchlistSyncQueueTable(attachedDatabase, alias);
  }
}

class WatchlistSyncQueueData extends DataClass
    implements Insertable<WatchlistSyncQueueData> {
  final int mediaId;
  final String status;
  final int progress;
  final double? score;
  final bool pendingSync;
  const WatchlistSyncQueueData(
      {required this.mediaId,
      required this.status,
      required this.progress,
      this.score,
      required this.pendingSync});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['media_id'] = Variable<int>(mediaId);
    map['status'] = Variable<String>(status);
    map['progress'] = Variable<int>(progress);
    if (!nullToAbsent || score != null) {
      map['score'] = Variable<double>(score);
    }
    map['pending_sync'] = Variable<bool>(pendingSync);
    return map;
  }

  WatchlistSyncQueueCompanion toCompanion(bool nullToAbsent) {
    return WatchlistSyncQueueCompanion(
      mediaId: Value(mediaId),
      status: Value(status),
      progress: Value(progress),
      score:
          score == null && nullToAbsent ? const Value.absent() : Value(score),
      pendingSync: Value(pendingSync),
    );
  }

  factory WatchlistSyncQueueData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WatchlistSyncQueueData(
      mediaId: serializer.fromJson<int>(json['mediaId']),
      status: serializer.fromJson<String>(json['status']),
      progress: serializer.fromJson<int>(json['progress']),
      score: serializer.fromJson<double?>(json['score']),
      pendingSync: serializer.fromJson<bool>(json['pendingSync']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'mediaId': serializer.toJson<int>(mediaId),
      'status': serializer.toJson<String>(status),
      'progress': serializer.toJson<int>(progress),
      'score': serializer.toJson<double?>(score),
      'pendingSync': serializer.toJson<bool>(pendingSync),
    };
  }

  WatchlistSyncQueueData copyWith(
          {int? mediaId,
          String? status,
          int? progress,
          Value<double?> score = const Value.absent(),
          bool? pendingSync}) =>
      WatchlistSyncQueueData(
        mediaId: mediaId ?? this.mediaId,
        status: status ?? this.status,
        progress: progress ?? this.progress,
        score: score.present ? score.value : this.score,
        pendingSync: pendingSync ?? this.pendingSync,
      );
  WatchlistSyncQueueData copyWithCompanion(WatchlistSyncQueueCompanion data) {
    return WatchlistSyncQueueData(
      mediaId: data.mediaId.present ? data.mediaId.value : this.mediaId,
      status: data.status.present ? data.status.value : this.status,
      progress: data.progress.present ? data.progress.value : this.progress,
      score: data.score.present ? data.score.value : this.score,
      pendingSync:
          data.pendingSync.present ? data.pendingSync.value : this.pendingSync,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WatchlistSyncQueueData(')
          ..write('mediaId: $mediaId, ')
          ..write('status: $status, ')
          ..write('progress: $progress, ')
          ..write('score: $score, ')
          ..write('pendingSync: $pendingSync')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(mediaId, status, progress, score, pendingSync);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WatchlistSyncQueueData &&
          other.mediaId == this.mediaId &&
          other.status == this.status &&
          other.progress == this.progress &&
          other.score == this.score &&
          other.pendingSync == this.pendingSync);
}

class WatchlistSyncQueueCompanion
    extends UpdateCompanion<WatchlistSyncQueueData> {
  final Value<int> mediaId;
  final Value<String> status;
  final Value<int> progress;
  final Value<double?> score;
  final Value<bool> pendingSync;
  const WatchlistSyncQueueCompanion({
    this.mediaId = const Value.absent(),
    this.status = const Value.absent(),
    this.progress = const Value.absent(),
    this.score = const Value.absent(),
    this.pendingSync = const Value.absent(),
  });
  WatchlistSyncQueueCompanion.insert({
    this.mediaId = const Value.absent(),
    required String status,
    required int progress,
    this.score = const Value.absent(),
    this.pendingSync = const Value.absent(),
  })  : status = Value(status),
        progress = Value(progress);
  static Insertable<WatchlistSyncQueueData> custom({
    Expression<int>? mediaId,
    Expression<String>? status,
    Expression<int>? progress,
    Expression<double>? score,
    Expression<bool>? pendingSync,
  }) {
    return RawValuesInsertable({
      if (mediaId != null) 'media_id': mediaId,
      if (status != null) 'status': status,
      if (progress != null) 'progress': progress,
      if (score != null) 'score': score,
      if (pendingSync != null) 'pending_sync': pendingSync,
    });
  }

  WatchlistSyncQueueCompanion copyWith(
      {Value<int>? mediaId,
      Value<String>? status,
      Value<int>? progress,
      Value<double?>? score,
      Value<bool>? pendingSync}) {
    return WatchlistSyncQueueCompanion(
      mediaId: mediaId ?? this.mediaId,
      status: status ?? this.status,
      progress: progress ?? this.progress,
      score: score ?? this.score,
      pendingSync: pendingSync ?? this.pendingSync,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (mediaId.present) {
      map['media_id'] = Variable<int>(mediaId.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (progress.present) {
      map['progress'] = Variable<int>(progress.value);
    }
    if (score.present) {
      map['score'] = Variable<double>(score.value);
    }
    if (pendingSync.present) {
      map['pending_sync'] = Variable<bool>(pendingSync.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('WatchlistSyncQueueCompanion(')
          ..write('mediaId: $mediaId, ')
          ..write('status: $status, ')
          ..write('progress: $progress, ')
          ..write('score: $score, ')
          ..write('pendingSync: $pendingSync')
          ..write(')'))
        .toString();
  }
}

class $CachedAnimesTable extends CachedAnimes
    with TableInfo<$CachedAnimesTable, CachedAnimeTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CachedAnimesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _anilistIdMeta =
      const VerificationMeta('anilistId');
  @override
  late final GeneratedColumn<int> anilistId = GeneratedColumn<int>(
      'anilist_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _jsonDataMeta =
      const VerificationMeta('jsonData');
  @override
  late final GeneratedColumn<String> jsonData = GeneratedColumn<String>(
      'json_data', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _cachedAtMeta =
      const VerificationMeta('cachedAt');
  @override
  late final GeneratedColumn<DateTime> cachedAt = GeneratedColumn<DateTime>(
      'cached_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _expiresAtMeta =
      const VerificationMeta('expiresAt');
  @override
  late final GeneratedColumn<DateTime> expiresAt = GeneratedColumn<DateTime>(
      'expires_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [anilistId, jsonData, cachedAt, expiresAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'cached_animes';
  @override
  VerificationContext validateIntegrity(
      Insertable<CachedAnimeTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('anilist_id')) {
      context.handle(_anilistIdMeta,
          anilistId.isAcceptableOrUnknown(data['anilist_id']!, _anilistIdMeta));
    }
    if (data.containsKey('json_data')) {
      context.handle(_jsonDataMeta,
          jsonData.isAcceptableOrUnknown(data['json_data']!, _jsonDataMeta));
    } else if (isInserting) {
      context.missing(_jsonDataMeta);
    }
    if (data.containsKey('cached_at')) {
      context.handle(_cachedAtMeta,
          cachedAt.isAcceptableOrUnknown(data['cached_at']!, _cachedAtMeta));
    } else if (isInserting) {
      context.missing(_cachedAtMeta);
    }
    if (data.containsKey('expires_at')) {
      context.handle(_expiresAtMeta,
          expiresAt.isAcceptableOrUnknown(data['expires_at']!, _expiresAtMeta));
    } else if (isInserting) {
      context.missing(_expiresAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {anilistId};
  @override
  CachedAnimeTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CachedAnimeTableData(
      anilistId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}anilist_id'])!,
      jsonData: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}json_data'])!,
      cachedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}cached_at'])!,
      expiresAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}expires_at'])!,
    );
  }

  @override
  $CachedAnimesTable createAlias(String alias) {
    return $CachedAnimesTable(attachedDatabase, alias);
  }
}

class CachedAnimeTableData extends DataClass
    implements Insertable<CachedAnimeTableData> {
  final int anilistId;
  final String jsonData;
  final DateTime cachedAt;
  final DateTime expiresAt;
  const CachedAnimeTableData(
      {required this.anilistId,
      required this.jsonData,
      required this.cachedAt,
      required this.expiresAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['anilist_id'] = Variable<int>(anilistId);
    map['json_data'] = Variable<String>(jsonData);
    map['cached_at'] = Variable<DateTime>(cachedAt);
    map['expires_at'] = Variable<DateTime>(expiresAt);
    return map;
  }

  CachedAnimesCompanion toCompanion(bool nullToAbsent) {
    return CachedAnimesCompanion(
      anilistId: Value(anilistId),
      jsonData: Value(jsonData),
      cachedAt: Value(cachedAt),
      expiresAt: Value(expiresAt),
    );
  }

  factory CachedAnimeTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CachedAnimeTableData(
      anilistId: serializer.fromJson<int>(json['anilistId']),
      jsonData: serializer.fromJson<String>(json['jsonData']),
      cachedAt: serializer.fromJson<DateTime>(json['cachedAt']),
      expiresAt: serializer.fromJson<DateTime>(json['expiresAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'anilistId': serializer.toJson<int>(anilistId),
      'jsonData': serializer.toJson<String>(jsonData),
      'cachedAt': serializer.toJson<DateTime>(cachedAt),
      'expiresAt': serializer.toJson<DateTime>(expiresAt),
    };
  }

  CachedAnimeTableData copyWith(
          {int? anilistId,
          String? jsonData,
          DateTime? cachedAt,
          DateTime? expiresAt}) =>
      CachedAnimeTableData(
        anilistId: anilistId ?? this.anilistId,
        jsonData: jsonData ?? this.jsonData,
        cachedAt: cachedAt ?? this.cachedAt,
        expiresAt: expiresAt ?? this.expiresAt,
      );
  CachedAnimeTableData copyWithCompanion(CachedAnimesCompanion data) {
    return CachedAnimeTableData(
      anilistId: data.anilistId.present ? data.anilistId.value : this.anilistId,
      jsonData: data.jsonData.present ? data.jsonData.value : this.jsonData,
      cachedAt: data.cachedAt.present ? data.cachedAt.value : this.cachedAt,
      expiresAt: data.expiresAt.present ? data.expiresAt.value : this.expiresAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CachedAnimeTableData(')
          ..write('anilistId: $anilistId, ')
          ..write('jsonData: $jsonData, ')
          ..write('cachedAt: $cachedAt, ')
          ..write('expiresAt: $expiresAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(anilistId, jsonData, cachedAt, expiresAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CachedAnimeTableData &&
          other.anilistId == this.anilistId &&
          other.jsonData == this.jsonData &&
          other.cachedAt == this.cachedAt &&
          other.expiresAt == this.expiresAt);
}

class CachedAnimesCompanion extends UpdateCompanion<CachedAnimeTableData> {
  final Value<int> anilistId;
  final Value<String> jsonData;
  final Value<DateTime> cachedAt;
  final Value<DateTime> expiresAt;
  const CachedAnimesCompanion({
    this.anilistId = const Value.absent(),
    this.jsonData = const Value.absent(),
    this.cachedAt = const Value.absent(),
    this.expiresAt = const Value.absent(),
  });
  CachedAnimesCompanion.insert({
    this.anilistId = const Value.absent(),
    required String jsonData,
    required DateTime cachedAt,
    required DateTime expiresAt,
  })  : jsonData = Value(jsonData),
        cachedAt = Value(cachedAt),
        expiresAt = Value(expiresAt);
  static Insertable<CachedAnimeTableData> custom({
    Expression<int>? anilistId,
    Expression<String>? jsonData,
    Expression<DateTime>? cachedAt,
    Expression<DateTime>? expiresAt,
  }) {
    return RawValuesInsertable({
      if (anilistId != null) 'anilist_id': anilistId,
      if (jsonData != null) 'json_data': jsonData,
      if (cachedAt != null) 'cached_at': cachedAt,
      if (expiresAt != null) 'expires_at': expiresAt,
    });
  }

  CachedAnimesCompanion copyWith(
      {Value<int>? anilistId,
      Value<String>? jsonData,
      Value<DateTime>? cachedAt,
      Value<DateTime>? expiresAt}) {
    return CachedAnimesCompanion(
      anilistId: anilistId ?? this.anilistId,
      jsonData: jsonData ?? this.jsonData,
      cachedAt: cachedAt ?? this.cachedAt,
      expiresAt: expiresAt ?? this.expiresAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (anilistId.present) {
      map['anilist_id'] = Variable<int>(anilistId.value);
    }
    if (jsonData.present) {
      map['json_data'] = Variable<String>(jsonData.value);
    }
    if (cachedAt.present) {
      map['cached_at'] = Variable<DateTime>(cachedAt.value);
    }
    if (expiresAt.present) {
      map['expires_at'] = Variable<DateTime>(expiresAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CachedAnimesCompanion(')
          ..write('anilistId: $anilistId, ')
          ..write('jsonData: $jsonData, ')
          ..write('cachedAt: $cachedAt, ')
          ..write('expiresAt: $expiresAt')
          ..write(')'))
        .toString();
  }
}

class $TvdbMappingsTable extends TvdbMappings
    with TableInfo<$TvdbMappingsTable, TvdbMappingTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TvdbMappingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _malIdMeta = const VerificationMeta('malId');
  @override
  late final GeneratedColumn<int> malId = GeneratedColumn<int>(
      'mal_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _tvdbIdMeta = const VerificationMeta('tvdbId');
  @override
  late final GeneratedColumn<int> tvdbId = GeneratedColumn<int>(
      'tvdb_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _tvdbSeasonMeta =
      const VerificationMeta('tvdbSeason');
  @override
  late final GeneratedColumn<int> tvdbSeason = GeneratedColumn<int>(
      'tvdb_season', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _anilistIdMeta =
      const VerificationMeta('anilistId');
  @override
  late final GeneratedColumn<int> anilistId = GeneratedColumn<int>(
      'anilist_id', aliasedName, true,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [malId, tvdbId, tvdbSeason, anilistId, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'tvdb_mappings';
  @override
  VerificationContext validateIntegrity(
      Insertable<TvdbMappingTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('mal_id')) {
      context.handle(
          _malIdMeta, malId.isAcceptableOrUnknown(data['mal_id']!, _malIdMeta));
    }
    if (data.containsKey('tvdb_id')) {
      context.handle(_tvdbIdMeta,
          tvdbId.isAcceptableOrUnknown(data['tvdb_id']!, _tvdbIdMeta));
    } else if (isInserting) {
      context.missing(_tvdbIdMeta);
    }
    if (data.containsKey('tvdb_season')) {
      context.handle(
          _tvdbSeasonMeta,
          tvdbSeason.isAcceptableOrUnknown(
              data['tvdb_season']!, _tvdbSeasonMeta));
    } else if (isInserting) {
      context.missing(_tvdbSeasonMeta);
    }
    if (data.containsKey('anilist_id')) {
      context.handle(_anilistIdMeta,
          anilistId.isAcceptableOrUnknown(data['anilist_id']!, _anilistIdMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {malId};
  @override
  TvdbMappingTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TvdbMappingTableData(
      malId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}mal_id'])!,
      tvdbId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}tvdb_id'])!,
      tvdbSeason: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}tvdb_season'])!,
      anilistId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}anilist_id']),
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $TvdbMappingsTable createAlias(String alias) {
    return $TvdbMappingsTable(attachedDatabase, alias);
  }
}

class TvdbMappingTableData extends DataClass
    implements Insertable<TvdbMappingTableData> {
  final int malId;
  final int tvdbId;
  final int tvdbSeason;
  final int? anilistId;
  final DateTime updatedAt;
  const TvdbMappingTableData(
      {required this.malId,
      required this.tvdbId,
      required this.tvdbSeason,
      this.anilistId,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['mal_id'] = Variable<int>(malId);
    map['tvdb_id'] = Variable<int>(tvdbId);
    map['tvdb_season'] = Variable<int>(tvdbSeason);
    if (!nullToAbsent || anilistId != null) {
      map['anilist_id'] = Variable<int>(anilistId);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  TvdbMappingsCompanion toCompanion(bool nullToAbsent) {
    return TvdbMappingsCompanion(
      malId: Value(malId),
      tvdbId: Value(tvdbId),
      tvdbSeason: Value(tvdbSeason),
      anilistId: anilistId == null && nullToAbsent
          ? const Value.absent()
          : Value(anilistId),
      updatedAt: Value(updatedAt),
    );
  }

  factory TvdbMappingTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TvdbMappingTableData(
      malId: serializer.fromJson<int>(json['malId']),
      tvdbId: serializer.fromJson<int>(json['tvdbId']),
      tvdbSeason: serializer.fromJson<int>(json['tvdbSeason']),
      anilistId: serializer.fromJson<int?>(json['anilistId']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'malId': serializer.toJson<int>(malId),
      'tvdbId': serializer.toJson<int>(tvdbId),
      'tvdbSeason': serializer.toJson<int>(tvdbSeason),
      'anilistId': serializer.toJson<int?>(anilistId),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  TvdbMappingTableData copyWith(
          {int? malId,
          int? tvdbId,
          int? tvdbSeason,
          Value<int?> anilistId = const Value.absent(),
          DateTime? updatedAt}) =>
      TvdbMappingTableData(
        malId: malId ?? this.malId,
        tvdbId: tvdbId ?? this.tvdbId,
        tvdbSeason: tvdbSeason ?? this.tvdbSeason,
        anilistId: anilistId.present ? anilistId.value : this.anilistId,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  TvdbMappingTableData copyWithCompanion(TvdbMappingsCompanion data) {
    return TvdbMappingTableData(
      malId: data.malId.present ? data.malId.value : this.malId,
      tvdbId: data.tvdbId.present ? data.tvdbId.value : this.tvdbId,
      tvdbSeason:
          data.tvdbSeason.present ? data.tvdbSeason.value : this.tvdbSeason,
      anilistId: data.anilistId.present ? data.anilistId.value : this.anilistId,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TvdbMappingTableData(')
          ..write('malId: $malId, ')
          ..write('tvdbId: $tvdbId, ')
          ..write('tvdbSeason: $tvdbSeason, ')
          ..write('anilistId: $anilistId, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(malId, tvdbId, tvdbSeason, anilistId, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TvdbMappingTableData &&
          other.malId == this.malId &&
          other.tvdbId == this.tvdbId &&
          other.tvdbSeason == this.tvdbSeason &&
          other.anilistId == this.anilistId &&
          other.updatedAt == this.updatedAt);
}

class TvdbMappingsCompanion extends UpdateCompanion<TvdbMappingTableData> {
  final Value<int> malId;
  final Value<int> tvdbId;
  final Value<int> tvdbSeason;
  final Value<int?> anilistId;
  final Value<DateTime> updatedAt;
  const TvdbMappingsCompanion({
    this.malId = const Value.absent(),
    this.tvdbId = const Value.absent(),
    this.tvdbSeason = const Value.absent(),
    this.anilistId = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  TvdbMappingsCompanion.insert({
    this.malId = const Value.absent(),
    required int tvdbId,
    required int tvdbSeason,
    this.anilistId = const Value.absent(),
    required DateTime updatedAt,
  })  : tvdbId = Value(tvdbId),
        tvdbSeason = Value(tvdbSeason),
        updatedAt = Value(updatedAt);
  static Insertable<TvdbMappingTableData> custom({
    Expression<int>? malId,
    Expression<int>? tvdbId,
    Expression<int>? tvdbSeason,
    Expression<int>? anilistId,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (malId != null) 'mal_id': malId,
      if (tvdbId != null) 'tvdb_id': tvdbId,
      if (tvdbSeason != null) 'tvdb_season': tvdbSeason,
      if (anilistId != null) 'anilist_id': anilistId,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  TvdbMappingsCompanion copyWith(
      {Value<int>? malId,
      Value<int>? tvdbId,
      Value<int>? tvdbSeason,
      Value<int?>? anilistId,
      Value<DateTime>? updatedAt}) {
    return TvdbMappingsCompanion(
      malId: malId ?? this.malId,
      tvdbId: tvdbId ?? this.tvdbId,
      tvdbSeason: tvdbSeason ?? this.tvdbSeason,
      anilistId: anilistId ?? this.anilistId,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (malId.present) {
      map['mal_id'] = Variable<int>(malId.value);
    }
    if (tvdbId.present) {
      map['tvdb_id'] = Variable<int>(tvdbId.value);
    }
    if (tvdbSeason.present) {
      map['tvdb_season'] = Variable<int>(tvdbSeason.value);
    }
    if (anilistId.present) {
      map['anilist_id'] = Variable<int>(anilistId.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TvdbMappingsCompanion(')
          ..write('malId: $malId, ')
          ..write('tvdbId: $tvdbId, ')
          ..write('tvdbSeason: $tvdbSeason, ')
          ..write('anilistId: $anilistId, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $NewEpisodesTable extends NewEpisodes
    with TableInfo<$NewEpisodesTable, NewEpisodeTableData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NewEpisodesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
      'key', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _showIdMeta = const VerificationMeta('showId');
  @override
  late final GeneratedColumn<int> showId = GeneratedColumn<int>(
      'show_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _showNameMeta =
      const VerificationMeta('showName');
  @override
  late final GeneratedColumn<String> showName = GeneratedColumn<String>(
      'show_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _seasonNumberMeta =
      const VerificationMeta('seasonNumber');
  @override
  late final GeneratedColumn<int> seasonNumber = GeneratedColumn<int>(
      'season_number', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _episodeNumberMeta =
      const VerificationMeta('episodeNumber');
  @override
  late final GeneratedColumn<int> episodeNumber = GeneratedColumn<int>(
      'episode_number', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _episodeNameMeta =
      const VerificationMeta('episodeName');
  @override
  late final GeneratedColumn<String> episodeName = GeneratedColumn<String>(
      'episode_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _posterPathMeta =
      const VerificationMeta('posterPath');
  @override
  late final GeneratedColumn<String> posterPath = GeneratedColumn<String>(
      'poster_path', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _airDateMeta =
      const VerificationMeta('airDate');
  @override
  late final GeneratedColumn<DateTime> airDate = GeneratedColumn<DateTime>(
      'air_date', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _detectedAtMeta =
      const VerificationMeta('detectedAt');
  @override
  late final GeneratedColumn<DateTime> detectedAt = GeneratedColumn<DateTime>(
      'detected_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  static const VerificationMeta _isReadMeta = const VerificationMeta('isRead');
  @override
  late final GeneratedColumn<bool> isRead = GeneratedColumn<bool>(
      'is_read', aliasedName, false,
      type: DriftSqlType.bool,
      requiredDuringInsert: false,
      defaultConstraints:
          GeneratedColumn.constraintIsAlways('CHECK ("is_read" IN (0, 1))'),
      defaultValue: const Constant(false));
  @override
  List<GeneratedColumn> get $columns => [
        key,
        showId,
        showName,
        seasonNumber,
        episodeNumber,
        episodeName,
        posterPath,
        airDate,
        detectedAt,
        isRead
      ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'new_episodes';
  @override
  VerificationContext validateIntegrity(
      Insertable<NewEpisodeTableData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
          _keyMeta, key.isAcceptableOrUnknown(data['key']!, _keyMeta));
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('show_id')) {
      context.handle(_showIdMeta,
          showId.isAcceptableOrUnknown(data['show_id']!, _showIdMeta));
    } else if (isInserting) {
      context.missing(_showIdMeta);
    }
    if (data.containsKey('show_name')) {
      context.handle(_showNameMeta,
          showName.isAcceptableOrUnknown(data['show_name']!, _showNameMeta));
    } else if (isInserting) {
      context.missing(_showNameMeta);
    }
    if (data.containsKey('season_number')) {
      context.handle(
          _seasonNumberMeta,
          seasonNumber.isAcceptableOrUnknown(
              data['season_number']!, _seasonNumberMeta));
    } else if (isInserting) {
      context.missing(_seasonNumberMeta);
    }
    if (data.containsKey('episode_number')) {
      context.handle(
          _episodeNumberMeta,
          episodeNumber.isAcceptableOrUnknown(
              data['episode_number']!, _episodeNumberMeta));
    } else if (isInserting) {
      context.missing(_episodeNumberMeta);
    }
    if (data.containsKey('episode_name')) {
      context.handle(
          _episodeNameMeta,
          episodeName.isAcceptableOrUnknown(
              data['episode_name']!, _episodeNameMeta));
    } else if (isInserting) {
      context.missing(_episodeNameMeta);
    }
    if (data.containsKey('poster_path')) {
      context.handle(
          _posterPathMeta,
          posterPath.isAcceptableOrUnknown(
              data['poster_path']!, _posterPathMeta));
    }
    if (data.containsKey('air_date')) {
      context.handle(_airDateMeta,
          airDate.isAcceptableOrUnknown(data['air_date']!, _airDateMeta));
    } else if (isInserting) {
      context.missing(_airDateMeta);
    }
    if (data.containsKey('detected_at')) {
      context.handle(
          _detectedAtMeta,
          detectedAt.isAcceptableOrUnknown(
              data['detected_at']!, _detectedAtMeta));
    } else if (isInserting) {
      context.missing(_detectedAtMeta);
    }
    if (data.containsKey('is_read')) {
      context.handle(_isReadMeta,
          isRead.isAcceptableOrUnknown(data['is_read']!, _isReadMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  NewEpisodeTableData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NewEpisodeTableData(
      key: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}key'])!,
      showId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}show_id'])!,
      showName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}show_name'])!,
      seasonNumber: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}season_number'])!,
      episodeNumber: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}episode_number'])!,
      episodeName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}episode_name'])!,
      posterPath: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}poster_path']),
      airDate: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}air_date'])!,
      detectedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}detected_at'])!,
      isRead: attachedDatabase.typeMapping
          .read(DriftSqlType.bool, data['${effectivePrefix}is_read'])!,
    );
  }

  @override
  $NewEpisodesTable createAlias(String alias) {
    return $NewEpisodesTable(attachedDatabase, alias);
  }
}

class NewEpisodeTableData extends DataClass
    implements Insertable<NewEpisodeTableData> {
  final String key;
  final int showId;
  final String showName;
  final int seasonNumber;
  final int episodeNumber;
  final String episodeName;
  final String? posterPath;
  final DateTime airDate;
  final DateTime detectedAt;
  final bool isRead;
  const NewEpisodeTableData(
      {required this.key,
      required this.showId,
      required this.showName,
      required this.seasonNumber,
      required this.episodeNumber,
      required this.episodeName,
      this.posterPath,
      required this.airDate,
      required this.detectedAt,
      required this.isRead});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['show_id'] = Variable<int>(showId);
    map['show_name'] = Variable<String>(showName);
    map['season_number'] = Variable<int>(seasonNumber);
    map['episode_number'] = Variable<int>(episodeNumber);
    map['episode_name'] = Variable<String>(episodeName);
    if (!nullToAbsent || posterPath != null) {
      map['poster_path'] = Variable<String>(posterPath);
    }
    map['air_date'] = Variable<DateTime>(airDate);
    map['detected_at'] = Variable<DateTime>(detectedAt);
    map['is_read'] = Variable<bool>(isRead);
    return map;
  }

  NewEpisodesCompanion toCompanion(bool nullToAbsent) {
    return NewEpisodesCompanion(
      key: Value(key),
      showId: Value(showId),
      showName: Value(showName),
      seasonNumber: Value(seasonNumber),
      episodeNumber: Value(episodeNumber),
      episodeName: Value(episodeName),
      posterPath: posterPath == null && nullToAbsent
          ? const Value.absent()
          : Value(posterPath),
      airDate: Value(airDate),
      detectedAt: Value(detectedAt),
      isRead: Value(isRead),
    );
  }

  factory NewEpisodeTableData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NewEpisodeTableData(
      key: serializer.fromJson<String>(json['key']),
      showId: serializer.fromJson<int>(json['showId']),
      showName: serializer.fromJson<String>(json['showName']),
      seasonNumber: serializer.fromJson<int>(json['seasonNumber']),
      episodeNumber: serializer.fromJson<int>(json['episodeNumber']),
      episodeName: serializer.fromJson<String>(json['episodeName']),
      posterPath: serializer.fromJson<String?>(json['posterPath']),
      airDate: serializer.fromJson<DateTime>(json['airDate']),
      detectedAt: serializer.fromJson<DateTime>(json['detectedAt']),
      isRead: serializer.fromJson<bool>(json['isRead']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'showId': serializer.toJson<int>(showId),
      'showName': serializer.toJson<String>(showName),
      'seasonNumber': serializer.toJson<int>(seasonNumber),
      'episodeNumber': serializer.toJson<int>(episodeNumber),
      'episodeName': serializer.toJson<String>(episodeName),
      'posterPath': serializer.toJson<String?>(posterPath),
      'airDate': serializer.toJson<DateTime>(airDate),
      'detectedAt': serializer.toJson<DateTime>(detectedAt),
      'isRead': serializer.toJson<bool>(isRead),
    };
  }

  NewEpisodeTableData copyWith(
          {String? key,
          int? showId,
          String? showName,
          int? seasonNumber,
          int? episodeNumber,
          String? episodeName,
          Value<String?> posterPath = const Value.absent(),
          DateTime? airDate,
          DateTime? detectedAt,
          bool? isRead}) =>
      NewEpisodeTableData(
        key: key ?? this.key,
        showId: showId ?? this.showId,
        showName: showName ?? this.showName,
        seasonNumber: seasonNumber ?? this.seasonNumber,
        episodeNumber: episodeNumber ?? this.episodeNumber,
        episodeName: episodeName ?? this.episodeName,
        posterPath: posterPath.present ? posterPath.value : this.posterPath,
        airDate: airDate ?? this.airDate,
        detectedAt: detectedAt ?? this.detectedAt,
        isRead: isRead ?? this.isRead,
      );
  NewEpisodeTableData copyWithCompanion(NewEpisodesCompanion data) {
    return NewEpisodeTableData(
      key: data.key.present ? data.key.value : this.key,
      showId: data.showId.present ? data.showId.value : this.showId,
      showName: data.showName.present ? data.showName.value : this.showName,
      seasonNumber: data.seasonNumber.present
          ? data.seasonNumber.value
          : this.seasonNumber,
      episodeNumber: data.episodeNumber.present
          ? data.episodeNumber.value
          : this.episodeNumber,
      episodeName:
          data.episodeName.present ? data.episodeName.value : this.episodeName,
      posterPath:
          data.posterPath.present ? data.posterPath.value : this.posterPath,
      airDate: data.airDate.present ? data.airDate.value : this.airDate,
      detectedAt:
          data.detectedAt.present ? data.detectedAt.value : this.detectedAt,
      isRead: data.isRead.present ? data.isRead.value : this.isRead,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NewEpisodeTableData(')
          ..write('key: $key, ')
          ..write('showId: $showId, ')
          ..write('showName: $showName, ')
          ..write('seasonNumber: $seasonNumber, ')
          ..write('episodeNumber: $episodeNumber, ')
          ..write('episodeName: $episodeName, ')
          ..write('posterPath: $posterPath, ')
          ..write('airDate: $airDate, ')
          ..write('detectedAt: $detectedAt, ')
          ..write('isRead: $isRead')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, showId, showName, seasonNumber,
      episodeNumber, episodeName, posterPath, airDate, detectedAt, isRead);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NewEpisodeTableData &&
          other.key == this.key &&
          other.showId == this.showId &&
          other.showName == this.showName &&
          other.seasonNumber == this.seasonNumber &&
          other.episodeNumber == this.episodeNumber &&
          other.episodeName == this.episodeName &&
          other.posterPath == this.posterPath &&
          other.airDate == this.airDate &&
          other.detectedAt == this.detectedAt &&
          other.isRead == this.isRead);
}

class NewEpisodesCompanion extends UpdateCompanion<NewEpisodeTableData> {
  final Value<String> key;
  final Value<int> showId;
  final Value<String> showName;
  final Value<int> seasonNumber;
  final Value<int> episodeNumber;
  final Value<String> episodeName;
  final Value<String?> posterPath;
  final Value<DateTime> airDate;
  final Value<DateTime> detectedAt;
  final Value<bool> isRead;
  final Value<int> rowid;
  const NewEpisodesCompanion({
    this.key = const Value.absent(),
    this.showId = const Value.absent(),
    this.showName = const Value.absent(),
    this.seasonNumber = const Value.absent(),
    this.episodeNumber = const Value.absent(),
    this.episodeName = const Value.absent(),
    this.posterPath = const Value.absent(),
    this.airDate = const Value.absent(),
    this.detectedAt = const Value.absent(),
    this.isRead = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  NewEpisodesCompanion.insert({
    required String key,
    required int showId,
    required String showName,
    required int seasonNumber,
    required int episodeNumber,
    required String episodeName,
    this.posterPath = const Value.absent(),
    required DateTime airDate,
    required DateTime detectedAt,
    this.isRead = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : key = Value(key),
        showId = Value(showId),
        showName = Value(showName),
        seasonNumber = Value(seasonNumber),
        episodeNumber = Value(episodeNumber),
        episodeName = Value(episodeName),
        airDate = Value(airDate),
        detectedAt = Value(detectedAt);
  static Insertable<NewEpisodeTableData> custom({
    Expression<String>? key,
    Expression<int>? showId,
    Expression<String>? showName,
    Expression<int>? seasonNumber,
    Expression<int>? episodeNumber,
    Expression<String>? episodeName,
    Expression<String>? posterPath,
    Expression<DateTime>? airDate,
    Expression<DateTime>? detectedAt,
    Expression<bool>? isRead,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (showId != null) 'show_id': showId,
      if (showName != null) 'show_name': showName,
      if (seasonNumber != null) 'season_number': seasonNumber,
      if (episodeNumber != null) 'episode_number': episodeNumber,
      if (episodeName != null) 'episode_name': episodeName,
      if (posterPath != null) 'poster_path': posterPath,
      if (airDate != null) 'air_date': airDate,
      if (detectedAt != null) 'detected_at': detectedAt,
      if (isRead != null) 'is_read': isRead,
      if (rowid != null) 'rowid': rowid,
    });
  }

  NewEpisodesCompanion copyWith(
      {Value<String>? key,
      Value<int>? showId,
      Value<String>? showName,
      Value<int>? seasonNumber,
      Value<int>? episodeNumber,
      Value<String>? episodeName,
      Value<String?>? posterPath,
      Value<DateTime>? airDate,
      Value<DateTime>? detectedAt,
      Value<bool>? isRead,
      Value<int>? rowid}) {
    return NewEpisodesCompanion(
      key: key ?? this.key,
      showId: showId ?? this.showId,
      showName: showName ?? this.showName,
      seasonNumber: seasonNumber ?? this.seasonNumber,
      episodeNumber: episodeNumber ?? this.episodeNumber,
      episodeName: episodeName ?? this.episodeName,
      posterPath: posterPath ?? this.posterPath,
      airDate: airDate ?? this.airDate,
      detectedAt: detectedAt ?? this.detectedAt,
      isRead: isRead ?? this.isRead,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (showId.present) {
      map['show_id'] = Variable<int>(showId.value);
    }
    if (showName.present) {
      map['show_name'] = Variable<String>(showName.value);
    }
    if (seasonNumber.present) {
      map['season_number'] = Variable<int>(seasonNumber.value);
    }
    if (episodeNumber.present) {
      map['episode_number'] = Variable<int>(episodeNumber.value);
    }
    if (episodeName.present) {
      map['episode_name'] = Variable<String>(episodeName.value);
    }
    if (posterPath.present) {
      map['poster_path'] = Variable<String>(posterPath.value);
    }
    if (airDate.present) {
      map['air_date'] = Variable<DateTime>(airDate.value);
    }
    if (detectedAt.present) {
      map['detected_at'] = Variable<DateTime>(detectedAt.value);
    }
    if (isRead.present) {
      map['is_read'] = Variable<bool>(isRead.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('NewEpisodesCompanion(')
          ..write('key: $key, ')
          ..write('showId: $showId, ')
          ..write('showName: $showName, ')
          ..write('seasonNumber: $seasonNumber, ')
          ..write('episodeNumber: $episodeNumber, ')
          ..write('episodeName: $episodeName, ')
          ..write('posterPath: $posterPath, ')
          ..write('airDate: $airDate, ')
          ..write('detectedAt: $detectedAt, ')
          ..write('isRead: $isRead, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PlayerSessionMappingsTable extends PlayerSessionMappings
    with TableInfo<$PlayerSessionMappingsTable, PlayerSessionMappingData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlayerSessionMappingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _providerNameMeta =
      const VerificationMeta('providerName');
  @override
  late final GeneratedColumn<String> providerName = GeneratedColumn<String>(
      'provider_name', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _anilistIdMeta =
      const VerificationMeta('anilistId');
  @override
  late final GeneratedColumn<int> anilistId = GeneratedColumn<int>(
      'anilist_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _providerSessionMeta =
      const VerificationMeta('providerSession');
  @override
  late final GeneratedColumn<String> providerSession = GeneratedColumn<String>(
      'provider_session', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [providerName, anilistId, providerSession, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'player_session_mappings';
  @override
  VerificationContext validateIntegrity(
      Insertable<PlayerSessionMappingData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('provider_name')) {
      context.handle(
          _providerNameMeta,
          providerName.isAcceptableOrUnknown(
              data['provider_name']!, _providerNameMeta));
    } else if (isInserting) {
      context.missing(_providerNameMeta);
    }
    if (data.containsKey('anilist_id')) {
      context.handle(_anilistIdMeta,
          anilistId.isAcceptableOrUnknown(data['anilist_id']!, _anilistIdMeta));
    } else if (isInserting) {
      context.missing(_anilistIdMeta);
    }
    if (data.containsKey('provider_session')) {
      context.handle(
          _providerSessionMeta,
          providerSession.isAcceptableOrUnknown(
              data['provider_session']!, _providerSessionMeta));
    } else if (isInserting) {
      context.missing(_providerSessionMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {providerName, anilistId};
  @override
  PlayerSessionMappingData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlayerSessionMappingData(
      providerName: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}provider_name'])!,
      anilistId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}anilist_id'])!,
      providerSession: attachedDatabase.typeMapping.read(
          DriftSqlType.string, data['${effectivePrefix}provider_session'])!,
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $PlayerSessionMappingsTable createAlias(String alias) {
    return $PlayerSessionMappingsTable(attachedDatabase, alias);
  }
}

class PlayerSessionMappingData extends DataClass
    implements Insertable<PlayerSessionMappingData> {
  /// Identifier of the streaming provider, e.g. 'animepahe', 'kite'.
  final String providerName;

  /// AniList entry ID (season-scoped — each AniList ID is one season).
  final int anilistId;

  /// Provider-side show/series session or ID string.
  final String providerSession;
  final DateTime updatedAt;
  const PlayerSessionMappingData(
      {required this.providerName,
      required this.anilistId,
      required this.providerSession,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['provider_name'] = Variable<String>(providerName);
    map['anilist_id'] = Variable<int>(anilistId);
    map['provider_session'] = Variable<String>(providerSession);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  PlayerSessionMappingsCompanion toCompanion(bool nullToAbsent) {
    return PlayerSessionMappingsCompanion(
      providerName: Value(providerName),
      anilistId: Value(anilistId),
      providerSession: Value(providerSession),
      updatedAt: Value(updatedAt),
    );
  }

  factory PlayerSessionMappingData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlayerSessionMappingData(
      providerName: serializer.fromJson<String>(json['providerName']),
      anilistId: serializer.fromJson<int>(json['anilistId']),
      providerSession: serializer.fromJson<String>(json['providerSession']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'providerName': serializer.toJson<String>(providerName),
      'anilistId': serializer.toJson<int>(anilistId),
      'providerSession': serializer.toJson<String>(providerSession),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  PlayerSessionMappingData copyWith(
          {String? providerName,
          int? anilistId,
          String? providerSession,
          DateTime? updatedAt}) =>
      PlayerSessionMappingData(
        providerName: providerName ?? this.providerName,
        anilistId: anilistId ?? this.anilistId,
        providerSession: providerSession ?? this.providerSession,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  PlayerSessionMappingData copyWithCompanion(
      PlayerSessionMappingsCompanion data) {
    return PlayerSessionMappingData(
      providerName: data.providerName.present
          ? data.providerName.value
          : this.providerName,
      anilistId: data.anilistId.present ? data.anilistId.value : this.anilistId,
      providerSession: data.providerSession.present
          ? data.providerSession.value
          : this.providerSession,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlayerSessionMappingData(')
          ..write('providerName: $providerName, ')
          ..write('anilistId: $anilistId, ')
          ..write('providerSession: $providerSession, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(providerName, anilistId, providerSession, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlayerSessionMappingData &&
          other.providerName == this.providerName &&
          other.anilistId == this.anilistId &&
          other.providerSession == this.providerSession &&
          other.updatedAt == this.updatedAt);
}

class PlayerSessionMappingsCompanion
    extends UpdateCompanion<PlayerSessionMappingData> {
  final Value<String> providerName;
  final Value<int> anilistId;
  final Value<String> providerSession;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const PlayerSessionMappingsCompanion({
    this.providerName = const Value.absent(),
    this.anilistId = const Value.absent(),
    this.providerSession = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PlayerSessionMappingsCompanion.insert({
    required String providerName,
    required int anilistId,
    required String providerSession,
    required DateTime updatedAt,
    this.rowid = const Value.absent(),
  })  : providerName = Value(providerName),
        anilistId = Value(anilistId),
        providerSession = Value(providerSession),
        updatedAt = Value(updatedAt);
  static Insertable<PlayerSessionMappingData> custom({
    Expression<String>? providerName,
    Expression<int>? anilistId,
    Expression<String>? providerSession,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (providerName != null) 'provider_name': providerName,
      if (anilistId != null) 'anilist_id': anilistId,
      if (providerSession != null) 'provider_session': providerSession,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PlayerSessionMappingsCompanion copyWith(
      {Value<String>? providerName,
      Value<int>? anilistId,
      Value<String>? providerSession,
      Value<DateTime>? updatedAt,
      Value<int>? rowid}) {
    return PlayerSessionMappingsCompanion(
      providerName: providerName ?? this.providerName,
      anilistId: anilistId ?? this.anilistId,
      providerSession: providerSession ?? this.providerSession,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (providerName.present) {
      map['provider_name'] = Variable<String>(providerName.value);
    }
    if (anilistId.present) {
      map['anilist_id'] = Variable<int>(anilistId.value);
    }
    if (providerSession.present) {
      map['provider_session'] = Variable<String>(providerSession.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('PlayerSessionMappingsCompanion(')
          ..write('providerName: $providerName, ')
          ..write('anilistId: $anilistId, ')
          ..write('providerSession: $providerSession, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $UserArtworkOverridesTable extends UserArtworkOverrides
    with TableInfo<$UserArtworkOverridesTable, UserArtworkOverrideData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserArtworkOverridesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _anilistIdMeta =
      const VerificationMeta('anilistId');
  @override
  late final GeneratedColumn<int> anilistId = GeneratedColumn<int>(
      'anilist_id', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: false);
  static const VerificationMeta _posterUrlMeta =
      const VerificationMeta('posterUrl');
  @override
  late final GeneratedColumn<String> posterUrl = GeneratedColumn<String>(
      'poster_url', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _backdropUrlMeta =
      const VerificationMeta('backdropUrl');
  @override
  late final GeneratedColumn<String> backdropUrl = GeneratedColumn<String>(
      'backdrop_url', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _bannerUrlMeta =
      const VerificationMeta('bannerUrl');
  @override
  late final GeneratedColumn<String> bannerUrl = GeneratedColumn<String>(
      'banner_url', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _logoUrlMeta =
      const VerificationMeta('logoUrl');
  @override
  late final GeneratedColumn<String> logoUrl = GeneratedColumn<String>(
      'logo_url', aliasedName, true,
      type: DriftSqlType.string, requiredDuringInsert: false);
  static const VerificationMeta _updatedAtMeta =
      const VerificationMeta('updatedAt');
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
      'updated_at', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns =>
      [anilistId, posterUrl, backdropUrl, bannerUrl, logoUrl, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_artwork_overrides';
  @override
  VerificationContext validateIntegrity(
      Insertable<UserArtworkOverrideData> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('anilist_id')) {
      context.handle(_anilistIdMeta,
          anilistId.isAcceptableOrUnknown(data['anilist_id']!, _anilistIdMeta));
    }
    if (data.containsKey('poster_url')) {
      context.handle(_posterUrlMeta,
          posterUrl.isAcceptableOrUnknown(data['poster_url']!, _posterUrlMeta));
    }
    if (data.containsKey('backdrop_url')) {
      context.handle(
          _backdropUrlMeta,
          backdropUrl.isAcceptableOrUnknown(
              data['backdrop_url']!, _backdropUrlMeta));
    }
    if (data.containsKey('banner_url')) {
      context.handle(_bannerUrlMeta,
          bannerUrl.isAcceptableOrUnknown(data['banner_url']!, _bannerUrlMeta));
    }
    if (data.containsKey('logo_url')) {
      context.handle(_logoUrlMeta,
          logoUrl.isAcceptableOrUnknown(data['logo_url']!, _logoUrlMeta));
    }
    if (data.containsKey('updated_at')) {
      context.handle(_updatedAtMeta,
          updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta));
    } else if (isInserting) {
      context.missing(_updatedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {anilistId};
  @override
  UserArtworkOverrideData map(Map<String, dynamic> data,
      {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserArtworkOverrideData(
      anilistId: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}anilist_id'])!,
      posterUrl: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}poster_url']),
      backdropUrl: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}backdrop_url']),
      bannerUrl: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}banner_url']),
      logoUrl: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}logo_url']),
      updatedAt: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}updated_at'])!,
    );
  }

  @override
  $UserArtworkOverridesTable createAlias(String alias) {
    return $UserArtworkOverridesTable(attachedDatabase, alias);
  }
}

class UserArtworkOverrideData extends DataClass
    implements Insertable<UserArtworkOverrideData> {
  final int anilistId;
  final String? posterUrl;
  final String? backdropUrl;
  final String? bannerUrl;
  final String? logoUrl;
  final DateTime updatedAt;
  const UserArtworkOverrideData(
      {required this.anilistId,
      this.posterUrl,
      this.backdropUrl,
      this.bannerUrl,
      this.logoUrl,
      required this.updatedAt});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['anilist_id'] = Variable<int>(anilistId);
    if (!nullToAbsent || posterUrl != null) {
      map['poster_url'] = Variable<String>(posterUrl);
    }
    if (!nullToAbsent || backdropUrl != null) {
      map['backdrop_url'] = Variable<String>(backdropUrl);
    }
    if (!nullToAbsent || bannerUrl != null) {
      map['banner_url'] = Variable<String>(bannerUrl);
    }
    if (!nullToAbsent || logoUrl != null) {
      map['logo_url'] = Variable<String>(logoUrl);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  UserArtworkOverridesCompanion toCompanion(bool nullToAbsent) {
    return UserArtworkOverridesCompanion(
      anilistId: Value(anilistId),
      posterUrl: posterUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(posterUrl),
      backdropUrl: backdropUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(backdropUrl),
      bannerUrl: bannerUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(bannerUrl),
      logoUrl: logoUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(logoUrl),
      updatedAt: Value(updatedAt),
    );
  }

  factory UserArtworkOverrideData.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserArtworkOverrideData(
      anilistId: serializer.fromJson<int>(json['anilistId']),
      posterUrl: serializer.fromJson<String?>(json['posterUrl']),
      backdropUrl: serializer.fromJson<String?>(json['backdropUrl']),
      bannerUrl: serializer.fromJson<String?>(json['bannerUrl']),
      logoUrl: serializer.fromJson<String?>(json['logoUrl']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'anilistId': serializer.toJson<int>(anilistId),
      'posterUrl': serializer.toJson<String?>(posterUrl),
      'backdropUrl': serializer.toJson<String?>(backdropUrl),
      'bannerUrl': serializer.toJson<String?>(bannerUrl),
      'logoUrl': serializer.toJson<String?>(logoUrl),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  UserArtworkOverrideData copyWith(
          {int? anilistId,
          Value<String?> posterUrl = const Value.absent(),
          Value<String?> backdropUrl = const Value.absent(),
          Value<String?> bannerUrl = const Value.absent(),
          Value<String?> logoUrl = const Value.absent(),
          DateTime? updatedAt}) =>
      UserArtworkOverrideData(
        anilistId: anilistId ?? this.anilistId,
        posterUrl: posterUrl.present ? posterUrl.value : this.posterUrl,
        backdropUrl: backdropUrl.present ? backdropUrl.value : this.backdropUrl,
        bannerUrl: bannerUrl.present ? bannerUrl.value : this.bannerUrl,
        logoUrl: logoUrl.present ? logoUrl.value : this.logoUrl,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  UserArtworkOverrideData copyWithCompanion(
      UserArtworkOverridesCompanion data) {
    return UserArtworkOverrideData(
      anilistId: data.anilistId.present ? data.anilistId.value : this.anilistId,
      posterUrl: data.posterUrl.present ? data.posterUrl.value : this.posterUrl,
      backdropUrl:
          data.backdropUrl.present ? data.backdropUrl.value : this.backdropUrl,
      bannerUrl: data.bannerUrl.present ? data.bannerUrl.value : this.bannerUrl,
      logoUrl: data.logoUrl.present ? data.logoUrl.value : this.logoUrl,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserArtworkOverrideData(')
          ..write('anilistId: $anilistId, ')
          ..write('posterUrl: $posterUrl, ')
          ..write('backdropUrl: $backdropUrl, ')
          ..write('bannerUrl: $bannerUrl, ')
          ..write('logoUrl: $logoUrl, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
      anilistId, posterUrl, backdropUrl, bannerUrl, logoUrl, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserArtworkOverrideData &&
          other.anilistId == this.anilistId &&
          other.posterUrl == this.posterUrl &&
          other.backdropUrl == this.backdropUrl &&
          other.bannerUrl == this.bannerUrl &&
          other.logoUrl == this.logoUrl &&
          other.updatedAt == this.updatedAt);
}

class UserArtworkOverridesCompanion
    extends UpdateCompanion<UserArtworkOverrideData> {
  final Value<int> anilistId;
  final Value<String?> posterUrl;
  final Value<String?> backdropUrl;
  final Value<String?> bannerUrl;
  final Value<String?> logoUrl;
  final Value<DateTime> updatedAt;
  const UserArtworkOverridesCompanion({
    this.anilistId = const Value.absent(),
    this.posterUrl = const Value.absent(),
    this.backdropUrl = const Value.absent(),
    this.bannerUrl = const Value.absent(),
    this.logoUrl = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  UserArtworkOverridesCompanion.insert({
    this.anilistId = const Value.absent(),
    this.posterUrl = const Value.absent(),
    this.backdropUrl = const Value.absent(),
    this.bannerUrl = const Value.absent(),
    this.logoUrl = const Value.absent(),
    required DateTime updatedAt,
  }) : updatedAt = Value(updatedAt);
  static Insertable<UserArtworkOverrideData> custom({
    Expression<int>? anilistId,
    Expression<String>? posterUrl,
    Expression<String>? backdropUrl,
    Expression<String>? bannerUrl,
    Expression<String>? logoUrl,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (anilistId != null) 'anilist_id': anilistId,
      if (posterUrl != null) 'poster_url': posterUrl,
      if (backdropUrl != null) 'backdrop_url': backdropUrl,
      if (bannerUrl != null) 'banner_url': bannerUrl,
      if (logoUrl != null) 'logo_url': logoUrl,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  UserArtworkOverridesCompanion copyWith(
      {Value<int>? anilistId,
      Value<String?>? posterUrl,
      Value<String?>? backdropUrl,
      Value<String?>? bannerUrl,
      Value<String?>? logoUrl,
      Value<DateTime>? updatedAt}) {
    return UserArtworkOverridesCompanion(
      anilistId: anilistId ?? this.anilistId,
      posterUrl: posterUrl ?? this.posterUrl,
      backdropUrl: backdropUrl ?? this.backdropUrl,
      bannerUrl: bannerUrl ?? this.bannerUrl,
      logoUrl: logoUrl ?? this.logoUrl,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (anilistId.present) {
      map['anilist_id'] = Variable<int>(anilistId.value);
    }
    if (posterUrl.present) {
      map['poster_url'] = Variable<String>(posterUrl.value);
    }
    if (backdropUrl.present) {
      map['backdrop_url'] = Variable<String>(backdropUrl.value);
    }
    if (bannerUrl.present) {
      map['banner_url'] = Variable<String>(bannerUrl.value);
    }
    if (logoUrl.present) {
      map['logo_url'] = Variable<String>(logoUrl.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserArtworkOverridesCompanion(')
          ..write('anilistId: $anilistId, ')
          ..write('posterUrl: $posterUrl, ')
          ..write('backdropUrl: $backdropUrl, ')
          ..write('bannerUrl: $bannerUrl, ')
          ..write('logoUrl: $logoUrl, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $WatchHistoriesTable watchHistories = $WatchHistoriesTable(this);
  late final $WatchlistItemsTable watchlistItems = $WatchlistItemsTable(this);
  late final $WatchlistSyncQueueTable watchlistSyncQueue =
      $WatchlistSyncQueueTable(this);
  late final $CachedAnimesTable cachedAnimes = $CachedAnimesTable(this);
  late final $TvdbMappingsTable tvdbMappings = $TvdbMappingsTable(this);
  late final $NewEpisodesTable newEpisodes = $NewEpisodesTable(this);
  late final $PlayerSessionMappingsTable playerSessionMappings =
      $PlayerSessionMappingsTable(this);
  late final $UserArtworkOverridesTable userArtworkOverrides =
      $UserArtworkOverridesTable(this);
  late final HistoryDao historyDao = HistoryDao(this as AppDatabase);
  late final EntriesDao entriesDao = EntriesDao(this as AppDatabase);
  late final AnimeDao animeDao = AnimeDao(this as AppDatabase);
  late final PlayerDao playerDao = PlayerDao(this as AppDatabase);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
        watchHistories,
        watchlistItems,
        watchlistSyncQueue,
        cachedAnimes,
        tvdbMappings,
        newEpisodes,
        playerSessionMappings,
        userArtworkOverrides
      ];
}

typedef $$WatchHistoriesTableCreateCompanionBuilder = WatchHistoriesCompanion
    Function({
  required String id,
  required int tmdbId,
  required String mediaType,
  required String title,
  Value<String?> posterPath,
  required int currentSeason,
  required int currentEpisode,
  required int totalSeasons,
  Value<int?> totalEpisodes,
  required int lastPositionSeconds,
  required int totalDurationSeconds,
  required double progressPercent,
  required DateTime lastWatchedAt,
  required DateTime createdAt,
  required bool isCompleted,
  required String episodesJson,
  Value<int> rowid,
});
typedef $$WatchHistoriesTableUpdateCompanionBuilder = WatchHistoriesCompanion
    Function({
  Value<String> id,
  Value<int> tmdbId,
  Value<String> mediaType,
  Value<String> title,
  Value<String?> posterPath,
  Value<int> currentSeason,
  Value<int> currentEpisode,
  Value<int> totalSeasons,
  Value<int?> totalEpisodes,
  Value<int> lastPositionSeconds,
  Value<int> totalDurationSeconds,
  Value<double> progressPercent,
  Value<DateTime> lastWatchedAt,
  Value<DateTime> createdAt,
  Value<bool> isCompleted,
  Value<String> episodesJson,
  Value<int> rowid,
});

class $$WatchHistoriesTableFilterComposer
    extends Composer<_$AppDatabase, $WatchHistoriesTable> {
  $$WatchHistoriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get tmdbId => $composableBuilder(
      column: $table.tmdbId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get mediaType => $composableBuilder(
      column: $table.mediaType, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get posterPath => $composableBuilder(
      column: $table.posterPath, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get currentSeason => $composableBuilder(
      column: $table.currentSeason, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get currentEpisode => $composableBuilder(
      column: $table.currentEpisode,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get totalSeasons => $composableBuilder(
      column: $table.totalSeasons, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get totalEpisodes => $composableBuilder(
      column: $table.totalEpisodes, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get lastPositionSeconds => $composableBuilder(
      column: $table.lastPositionSeconds,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get totalDurationSeconds => $composableBuilder(
      column: $table.totalDurationSeconds,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get progressPercent => $composableBuilder(
      column: $table.progressPercent,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get lastWatchedAt => $composableBuilder(
      column: $table.lastWatchedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isCompleted => $composableBuilder(
      column: $table.isCompleted, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get episodesJson => $composableBuilder(
      column: $table.episodesJson, builder: (column) => ColumnFilters(column));
}

class $$WatchHistoriesTableOrderingComposer
    extends Composer<_$AppDatabase, $WatchHistoriesTable> {
  $$WatchHistoriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get tmdbId => $composableBuilder(
      column: $table.tmdbId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get mediaType => $composableBuilder(
      column: $table.mediaType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get posterPath => $composableBuilder(
      column: $table.posterPath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get currentSeason => $composableBuilder(
      column: $table.currentSeason,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get currentEpisode => $composableBuilder(
      column: $table.currentEpisode,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get totalSeasons => $composableBuilder(
      column: $table.totalSeasons,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get totalEpisodes => $composableBuilder(
      column: $table.totalEpisodes,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get lastPositionSeconds => $composableBuilder(
      column: $table.lastPositionSeconds,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get totalDurationSeconds => $composableBuilder(
      column: $table.totalDurationSeconds,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get progressPercent => $composableBuilder(
      column: $table.progressPercent,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get lastWatchedAt => $composableBuilder(
      column: $table.lastWatchedAt,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
      column: $table.createdAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isCompleted => $composableBuilder(
      column: $table.isCompleted, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get episodesJson => $composableBuilder(
      column: $table.episodesJson,
      builder: (column) => ColumnOrderings(column));
}

class $$WatchHistoriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $WatchHistoriesTable> {
  $$WatchHistoriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get tmdbId =>
      $composableBuilder(column: $table.tmdbId, builder: (column) => column);

  GeneratedColumn<String> get mediaType =>
      $composableBuilder(column: $table.mediaType, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get posterPath => $composableBuilder(
      column: $table.posterPath, builder: (column) => column);

  GeneratedColumn<int> get currentSeason => $composableBuilder(
      column: $table.currentSeason, builder: (column) => column);

  GeneratedColumn<int> get currentEpisode => $composableBuilder(
      column: $table.currentEpisode, builder: (column) => column);

  GeneratedColumn<int> get totalSeasons => $composableBuilder(
      column: $table.totalSeasons, builder: (column) => column);

  GeneratedColumn<int> get totalEpisodes => $composableBuilder(
      column: $table.totalEpisodes, builder: (column) => column);

  GeneratedColumn<int> get lastPositionSeconds => $composableBuilder(
      column: $table.lastPositionSeconds, builder: (column) => column);

  GeneratedColumn<int> get totalDurationSeconds => $composableBuilder(
      column: $table.totalDurationSeconds, builder: (column) => column);

  GeneratedColumn<double> get progressPercent => $composableBuilder(
      column: $table.progressPercent, builder: (column) => column);

  GeneratedColumn<DateTime> get lastWatchedAt => $composableBuilder(
      column: $table.lastWatchedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<bool> get isCompleted => $composableBuilder(
      column: $table.isCompleted, builder: (column) => column);

  GeneratedColumn<String> get episodesJson => $composableBuilder(
      column: $table.episodesJson, builder: (column) => column);
}

class $$WatchHistoriesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $WatchHistoriesTable,
    WatchHistoryTableData,
    $$WatchHistoriesTableFilterComposer,
    $$WatchHistoriesTableOrderingComposer,
    $$WatchHistoriesTableAnnotationComposer,
    $$WatchHistoriesTableCreateCompanionBuilder,
    $$WatchHistoriesTableUpdateCompanionBuilder,
    (
      WatchHistoryTableData,
      BaseReferences<_$AppDatabase, $WatchHistoriesTable, WatchHistoryTableData>
    ),
    WatchHistoryTableData,
    PrefetchHooks Function()> {
  $$WatchHistoriesTableTableManager(
      _$AppDatabase db, $WatchHistoriesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WatchHistoriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WatchHistoriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WatchHistoriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<int> tmdbId = const Value.absent(),
            Value<String> mediaType = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String?> posterPath = const Value.absent(),
            Value<int> currentSeason = const Value.absent(),
            Value<int> currentEpisode = const Value.absent(),
            Value<int> totalSeasons = const Value.absent(),
            Value<int?> totalEpisodes = const Value.absent(),
            Value<int> lastPositionSeconds = const Value.absent(),
            Value<int> totalDurationSeconds = const Value.absent(),
            Value<double> progressPercent = const Value.absent(),
            Value<DateTime> lastWatchedAt = const Value.absent(),
            Value<DateTime> createdAt = const Value.absent(),
            Value<bool> isCompleted = const Value.absent(),
            Value<String> episodesJson = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              WatchHistoriesCompanion(
            id: id,
            tmdbId: tmdbId,
            mediaType: mediaType,
            title: title,
            posterPath: posterPath,
            currentSeason: currentSeason,
            currentEpisode: currentEpisode,
            totalSeasons: totalSeasons,
            totalEpisodes: totalEpisodes,
            lastPositionSeconds: lastPositionSeconds,
            totalDurationSeconds: totalDurationSeconds,
            progressPercent: progressPercent,
            lastWatchedAt: lastWatchedAt,
            createdAt: createdAt,
            isCompleted: isCompleted,
            episodesJson: episodesJson,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required int tmdbId,
            required String mediaType,
            required String title,
            Value<String?> posterPath = const Value.absent(),
            required int currentSeason,
            required int currentEpisode,
            required int totalSeasons,
            Value<int?> totalEpisodes = const Value.absent(),
            required int lastPositionSeconds,
            required int totalDurationSeconds,
            required double progressPercent,
            required DateTime lastWatchedAt,
            required DateTime createdAt,
            required bool isCompleted,
            required String episodesJson,
            Value<int> rowid = const Value.absent(),
          }) =>
              WatchHistoriesCompanion.insert(
            id: id,
            tmdbId: tmdbId,
            mediaType: mediaType,
            title: title,
            posterPath: posterPath,
            currentSeason: currentSeason,
            currentEpisode: currentEpisode,
            totalSeasons: totalSeasons,
            totalEpisodes: totalEpisodes,
            lastPositionSeconds: lastPositionSeconds,
            totalDurationSeconds: totalDurationSeconds,
            progressPercent: progressPercent,
            lastWatchedAt: lastWatchedAt,
            createdAt: createdAt,
            isCompleted: isCompleted,
            episodesJson: episodesJson,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$WatchHistoriesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $WatchHistoriesTable,
    WatchHistoryTableData,
    $$WatchHistoriesTableFilterComposer,
    $$WatchHistoriesTableOrderingComposer,
    $$WatchHistoriesTableAnnotationComposer,
    $$WatchHistoriesTableCreateCompanionBuilder,
    $$WatchHistoriesTableUpdateCompanionBuilder,
    (
      WatchHistoryTableData,
      BaseReferences<_$AppDatabase, $WatchHistoriesTable, WatchHistoryTableData>
    ),
    WatchHistoryTableData,
    PrefetchHooks Function()>;
typedef $$WatchlistItemsTableCreateCompanionBuilder = WatchlistItemsCompanion
    Function({
  Value<int> id,
  required String title,
  Value<String?> posterPath,
  Value<String?> backdropPath,
  required String mediaType,
  required DateTime addedAt,
  Value<double?> voteAverage,
  Value<String?> releaseDate,
  Value<String?> overview,
  Value<bool> pendingSync,
});
typedef $$WatchlistItemsTableUpdateCompanionBuilder = WatchlistItemsCompanion
    Function({
  Value<int> id,
  Value<String> title,
  Value<String?> posterPath,
  Value<String?> backdropPath,
  Value<String> mediaType,
  Value<DateTime> addedAt,
  Value<double?> voteAverage,
  Value<String?> releaseDate,
  Value<String?> overview,
  Value<bool> pendingSync,
});

class $$WatchlistItemsTableFilterComposer
    extends Composer<_$AppDatabase, $WatchlistItemsTable> {
  $$WatchlistItemsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get posterPath => $composableBuilder(
      column: $table.posterPath, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get backdropPath => $composableBuilder(
      column: $table.backdropPath, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get mediaType => $composableBuilder(
      column: $table.mediaType, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get addedAt => $composableBuilder(
      column: $table.addedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get voteAverage => $composableBuilder(
      column: $table.voteAverage, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get releaseDate => $composableBuilder(
      column: $table.releaseDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get overview => $composableBuilder(
      column: $table.overview, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get pendingSync => $composableBuilder(
      column: $table.pendingSync, builder: (column) => ColumnFilters(column));
}

class $$WatchlistItemsTableOrderingComposer
    extends Composer<_$AppDatabase, $WatchlistItemsTable> {
  $$WatchlistItemsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get posterPath => $composableBuilder(
      column: $table.posterPath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get backdropPath => $composableBuilder(
      column: $table.backdropPath,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get mediaType => $composableBuilder(
      column: $table.mediaType, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get addedAt => $composableBuilder(
      column: $table.addedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get voteAverage => $composableBuilder(
      column: $table.voteAverage, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get releaseDate => $composableBuilder(
      column: $table.releaseDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get overview => $composableBuilder(
      column: $table.overview, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get pendingSync => $composableBuilder(
      column: $table.pendingSync, builder: (column) => ColumnOrderings(column));
}

class $$WatchlistItemsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WatchlistItemsTable> {
  $$WatchlistItemsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<String> get posterPath => $composableBuilder(
      column: $table.posterPath, builder: (column) => column);

  GeneratedColumn<String> get backdropPath => $composableBuilder(
      column: $table.backdropPath, builder: (column) => column);

  GeneratedColumn<String> get mediaType =>
      $composableBuilder(column: $table.mediaType, builder: (column) => column);

  GeneratedColumn<DateTime> get addedAt =>
      $composableBuilder(column: $table.addedAt, builder: (column) => column);

  GeneratedColumn<double> get voteAverage => $composableBuilder(
      column: $table.voteAverage, builder: (column) => column);

  GeneratedColumn<String> get releaseDate => $composableBuilder(
      column: $table.releaseDate, builder: (column) => column);

  GeneratedColumn<String> get overview =>
      $composableBuilder(column: $table.overview, builder: (column) => column);

  GeneratedColumn<bool> get pendingSync => $composableBuilder(
      column: $table.pendingSync, builder: (column) => column);
}

class $$WatchlistItemsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $WatchlistItemsTable,
    WatchlistItemTableData,
    $$WatchlistItemsTableFilterComposer,
    $$WatchlistItemsTableOrderingComposer,
    $$WatchlistItemsTableAnnotationComposer,
    $$WatchlistItemsTableCreateCompanionBuilder,
    $$WatchlistItemsTableUpdateCompanionBuilder,
    (
      WatchlistItemTableData,
      BaseReferences<_$AppDatabase, $WatchlistItemsTable,
          WatchlistItemTableData>
    ),
    WatchlistItemTableData,
    PrefetchHooks Function()> {
  $$WatchlistItemsTableTableManager(
      _$AppDatabase db, $WatchlistItemsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WatchlistItemsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WatchlistItemsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WatchlistItemsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> id = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<String?> posterPath = const Value.absent(),
            Value<String?> backdropPath = const Value.absent(),
            Value<String> mediaType = const Value.absent(),
            Value<DateTime> addedAt = const Value.absent(),
            Value<double?> voteAverage = const Value.absent(),
            Value<String?> releaseDate = const Value.absent(),
            Value<String?> overview = const Value.absent(),
            Value<bool> pendingSync = const Value.absent(),
          }) =>
              WatchlistItemsCompanion(
            id: id,
            title: title,
            posterPath: posterPath,
            backdropPath: backdropPath,
            mediaType: mediaType,
            addedAt: addedAt,
            voteAverage: voteAverage,
            releaseDate: releaseDate,
            overview: overview,
            pendingSync: pendingSync,
          ),
          createCompanionCallback: ({
            Value<int> id = const Value.absent(),
            required String title,
            Value<String?> posterPath = const Value.absent(),
            Value<String?> backdropPath = const Value.absent(),
            required String mediaType,
            required DateTime addedAt,
            Value<double?> voteAverage = const Value.absent(),
            Value<String?> releaseDate = const Value.absent(),
            Value<String?> overview = const Value.absent(),
            Value<bool> pendingSync = const Value.absent(),
          }) =>
              WatchlistItemsCompanion.insert(
            id: id,
            title: title,
            posterPath: posterPath,
            backdropPath: backdropPath,
            mediaType: mediaType,
            addedAt: addedAt,
            voteAverage: voteAverage,
            releaseDate: releaseDate,
            overview: overview,
            pendingSync: pendingSync,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$WatchlistItemsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $WatchlistItemsTable,
    WatchlistItemTableData,
    $$WatchlistItemsTableFilterComposer,
    $$WatchlistItemsTableOrderingComposer,
    $$WatchlistItemsTableAnnotationComposer,
    $$WatchlistItemsTableCreateCompanionBuilder,
    $$WatchlistItemsTableUpdateCompanionBuilder,
    (
      WatchlistItemTableData,
      BaseReferences<_$AppDatabase, $WatchlistItemsTable,
          WatchlistItemTableData>
    ),
    WatchlistItemTableData,
    PrefetchHooks Function()>;
typedef $$WatchlistSyncQueueTableCreateCompanionBuilder
    = WatchlistSyncQueueCompanion Function({
  Value<int> mediaId,
  required String status,
  required int progress,
  Value<double?> score,
  Value<bool> pendingSync,
});
typedef $$WatchlistSyncQueueTableUpdateCompanionBuilder
    = WatchlistSyncQueueCompanion Function({
  Value<int> mediaId,
  Value<String> status,
  Value<int> progress,
  Value<double?> score,
  Value<bool> pendingSync,
});

class $$WatchlistSyncQueueTableFilterComposer
    extends Composer<_$AppDatabase, $WatchlistSyncQueueTable> {
  $$WatchlistSyncQueueTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get mediaId => $composableBuilder(
      column: $table.mediaId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get progress => $composableBuilder(
      column: $table.progress, builder: (column) => ColumnFilters(column));

  ColumnFilters<double> get score => $composableBuilder(
      column: $table.score, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get pendingSync => $composableBuilder(
      column: $table.pendingSync, builder: (column) => ColumnFilters(column));
}

class $$WatchlistSyncQueueTableOrderingComposer
    extends Composer<_$AppDatabase, $WatchlistSyncQueueTable> {
  $$WatchlistSyncQueueTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get mediaId => $composableBuilder(
      column: $table.mediaId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get status => $composableBuilder(
      column: $table.status, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get progress => $composableBuilder(
      column: $table.progress, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<double> get score => $composableBuilder(
      column: $table.score, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get pendingSync => $composableBuilder(
      column: $table.pendingSync, builder: (column) => ColumnOrderings(column));
}

class $$WatchlistSyncQueueTableAnnotationComposer
    extends Composer<_$AppDatabase, $WatchlistSyncQueueTable> {
  $$WatchlistSyncQueueTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get mediaId =>
      $composableBuilder(column: $table.mediaId, builder: (column) => column);

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get progress =>
      $composableBuilder(column: $table.progress, builder: (column) => column);

  GeneratedColumn<double> get score =>
      $composableBuilder(column: $table.score, builder: (column) => column);

  GeneratedColumn<bool> get pendingSync => $composableBuilder(
      column: $table.pendingSync, builder: (column) => column);
}

class $$WatchlistSyncQueueTableTableManager extends RootTableManager<
    _$AppDatabase,
    $WatchlistSyncQueueTable,
    WatchlistSyncQueueData,
    $$WatchlistSyncQueueTableFilterComposer,
    $$WatchlistSyncQueueTableOrderingComposer,
    $$WatchlistSyncQueueTableAnnotationComposer,
    $$WatchlistSyncQueueTableCreateCompanionBuilder,
    $$WatchlistSyncQueueTableUpdateCompanionBuilder,
    (
      WatchlistSyncQueueData,
      BaseReferences<_$AppDatabase, $WatchlistSyncQueueTable,
          WatchlistSyncQueueData>
    ),
    WatchlistSyncQueueData,
    PrefetchHooks Function()> {
  $$WatchlistSyncQueueTableTableManager(
      _$AppDatabase db, $WatchlistSyncQueueTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WatchlistSyncQueueTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WatchlistSyncQueueTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WatchlistSyncQueueTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> mediaId = const Value.absent(),
            Value<String> status = const Value.absent(),
            Value<int> progress = const Value.absent(),
            Value<double?> score = const Value.absent(),
            Value<bool> pendingSync = const Value.absent(),
          }) =>
              WatchlistSyncQueueCompanion(
            mediaId: mediaId,
            status: status,
            progress: progress,
            score: score,
            pendingSync: pendingSync,
          ),
          createCompanionCallback: ({
            Value<int> mediaId = const Value.absent(),
            required String status,
            required int progress,
            Value<double?> score = const Value.absent(),
            Value<bool> pendingSync = const Value.absent(),
          }) =>
              WatchlistSyncQueueCompanion.insert(
            mediaId: mediaId,
            status: status,
            progress: progress,
            score: score,
            pendingSync: pendingSync,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$WatchlistSyncQueueTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $WatchlistSyncQueueTable,
    WatchlistSyncQueueData,
    $$WatchlistSyncQueueTableFilterComposer,
    $$WatchlistSyncQueueTableOrderingComposer,
    $$WatchlistSyncQueueTableAnnotationComposer,
    $$WatchlistSyncQueueTableCreateCompanionBuilder,
    $$WatchlistSyncQueueTableUpdateCompanionBuilder,
    (
      WatchlistSyncQueueData,
      BaseReferences<_$AppDatabase, $WatchlistSyncQueueTable,
          WatchlistSyncQueueData>
    ),
    WatchlistSyncQueueData,
    PrefetchHooks Function()>;
typedef $$CachedAnimesTableCreateCompanionBuilder = CachedAnimesCompanion
    Function({
  Value<int> anilistId,
  required String jsonData,
  required DateTime cachedAt,
  required DateTime expiresAt,
});
typedef $$CachedAnimesTableUpdateCompanionBuilder = CachedAnimesCompanion
    Function({
  Value<int> anilistId,
  Value<String> jsonData,
  Value<DateTime> cachedAt,
  Value<DateTime> expiresAt,
});

class $$CachedAnimesTableFilterComposer
    extends Composer<_$AppDatabase, $CachedAnimesTable> {
  $$CachedAnimesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get anilistId => $composableBuilder(
      column: $table.anilistId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get jsonData => $composableBuilder(
      column: $table.jsonData, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get cachedAt => $composableBuilder(
      column: $table.cachedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get expiresAt => $composableBuilder(
      column: $table.expiresAt, builder: (column) => ColumnFilters(column));
}

class $$CachedAnimesTableOrderingComposer
    extends Composer<_$AppDatabase, $CachedAnimesTable> {
  $$CachedAnimesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get anilistId => $composableBuilder(
      column: $table.anilistId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get jsonData => $composableBuilder(
      column: $table.jsonData, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get cachedAt => $composableBuilder(
      column: $table.cachedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get expiresAt => $composableBuilder(
      column: $table.expiresAt, builder: (column) => ColumnOrderings(column));
}

class $$CachedAnimesTableAnnotationComposer
    extends Composer<_$AppDatabase, $CachedAnimesTable> {
  $$CachedAnimesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get anilistId =>
      $composableBuilder(column: $table.anilistId, builder: (column) => column);

  GeneratedColumn<String> get jsonData =>
      $composableBuilder(column: $table.jsonData, builder: (column) => column);

  GeneratedColumn<DateTime> get cachedAt =>
      $composableBuilder(column: $table.cachedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get expiresAt =>
      $composableBuilder(column: $table.expiresAt, builder: (column) => column);
}

class $$CachedAnimesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CachedAnimesTable,
    CachedAnimeTableData,
    $$CachedAnimesTableFilterComposer,
    $$CachedAnimesTableOrderingComposer,
    $$CachedAnimesTableAnnotationComposer,
    $$CachedAnimesTableCreateCompanionBuilder,
    $$CachedAnimesTableUpdateCompanionBuilder,
    (
      CachedAnimeTableData,
      BaseReferences<_$AppDatabase, $CachedAnimesTable, CachedAnimeTableData>
    ),
    CachedAnimeTableData,
    PrefetchHooks Function()> {
  $$CachedAnimesTableTableManager(_$AppDatabase db, $CachedAnimesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CachedAnimesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CachedAnimesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CachedAnimesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> anilistId = const Value.absent(),
            Value<String> jsonData = const Value.absent(),
            Value<DateTime> cachedAt = const Value.absent(),
            Value<DateTime> expiresAt = const Value.absent(),
          }) =>
              CachedAnimesCompanion(
            anilistId: anilistId,
            jsonData: jsonData,
            cachedAt: cachedAt,
            expiresAt: expiresAt,
          ),
          createCompanionCallback: ({
            Value<int> anilistId = const Value.absent(),
            required String jsonData,
            required DateTime cachedAt,
            required DateTime expiresAt,
          }) =>
              CachedAnimesCompanion.insert(
            anilistId: anilistId,
            jsonData: jsonData,
            cachedAt: cachedAt,
            expiresAt: expiresAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$CachedAnimesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CachedAnimesTable,
    CachedAnimeTableData,
    $$CachedAnimesTableFilterComposer,
    $$CachedAnimesTableOrderingComposer,
    $$CachedAnimesTableAnnotationComposer,
    $$CachedAnimesTableCreateCompanionBuilder,
    $$CachedAnimesTableUpdateCompanionBuilder,
    (
      CachedAnimeTableData,
      BaseReferences<_$AppDatabase, $CachedAnimesTable, CachedAnimeTableData>
    ),
    CachedAnimeTableData,
    PrefetchHooks Function()>;
typedef $$TvdbMappingsTableCreateCompanionBuilder = TvdbMappingsCompanion
    Function({
  Value<int> malId,
  required int tvdbId,
  required int tvdbSeason,
  Value<int?> anilistId,
  required DateTime updatedAt,
});
typedef $$TvdbMappingsTableUpdateCompanionBuilder = TvdbMappingsCompanion
    Function({
  Value<int> malId,
  Value<int> tvdbId,
  Value<int> tvdbSeason,
  Value<int?> anilistId,
  Value<DateTime> updatedAt,
});

class $$TvdbMappingsTableFilterComposer
    extends Composer<_$AppDatabase, $TvdbMappingsTable> {
  $$TvdbMappingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get malId => $composableBuilder(
      column: $table.malId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get tvdbId => $composableBuilder(
      column: $table.tvdbId, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get tvdbSeason => $composableBuilder(
      column: $table.tvdbSeason, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get anilistId => $composableBuilder(
      column: $table.anilistId, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$TvdbMappingsTableOrderingComposer
    extends Composer<_$AppDatabase, $TvdbMappingsTable> {
  $$TvdbMappingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get malId => $composableBuilder(
      column: $table.malId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get tvdbId => $composableBuilder(
      column: $table.tvdbId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get tvdbSeason => $composableBuilder(
      column: $table.tvdbSeason, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get anilistId => $composableBuilder(
      column: $table.anilistId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$TvdbMappingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TvdbMappingsTable> {
  $$TvdbMappingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get malId =>
      $composableBuilder(column: $table.malId, builder: (column) => column);

  GeneratedColumn<int> get tvdbId =>
      $composableBuilder(column: $table.tvdbId, builder: (column) => column);

  GeneratedColumn<int> get tvdbSeason => $composableBuilder(
      column: $table.tvdbSeason, builder: (column) => column);

  GeneratedColumn<int> get anilistId =>
      $composableBuilder(column: $table.anilistId, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$TvdbMappingsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $TvdbMappingsTable,
    TvdbMappingTableData,
    $$TvdbMappingsTableFilterComposer,
    $$TvdbMappingsTableOrderingComposer,
    $$TvdbMappingsTableAnnotationComposer,
    $$TvdbMappingsTableCreateCompanionBuilder,
    $$TvdbMappingsTableUpdateCompanionBuilder,
    (
      TvdbMappingTableData,
      BaseReferences<_$AppDatabase, $TvdbMappingsTable, TvdbMappingTableData>
    ),
    TvdbMappingTableData,
    PrefetchHooks Function()> {
  $$TvdbMappingsTableTableManager(_$AppDatabase db, $TvdbMappingsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TvdbMappingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TvdbMappingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TvdbMappingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> malId = const Value.absent(),
            Value<int> tvdbId = const Value.absent(),
            Value<int> tvdbSeason = const Value.absent(),
            Value<int?> anilistId = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              TvdbMappingsCompanion(
            malId: malId,
            tvdbId: tvdbId,
            tvdbSeason: tvdbSeason,
            anilistId: anilistId,
            updatedAt: updatedAt,
          ),
          createCompanionCallback: ({
            Value<int> malId = const Value.absent(),
            required int tvdbId,
            required int tvdbSeason,
            Value<int?> anilistId = const Value.absent(),
            required DateTime updatedAt,
          }) =>
              TvdbMappingsCompanion.insert(
            malId: malId,
            tvdbId: tvdbId,
            tvdbSeason: tvdbSeason,
            anilistId: anilistId,
            updatedAt: updatedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$TvdbMappingsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $TvdbMappingsTable,
    TvdbMappingTableData,
    $$TvdbMappingsTableFilterComposer,
    $$TvdbMappingsTableOrderingComposer,
    $$TvdbMappingsTableAnnotationComposer,
    $$TvdbMappingsTableCreateCompanionBuilder,
    $$TvdbMappingsTableUpdateCompanionBuilder,
    (
      TvdbMappingTableData,
      BaseReferences<_$AppDatabase, $TvdbMappingsTable, TvdbMappingTableData>
    ),
    TvdbMappingTableData,
    PrefetchHooks Function()>;
typedef $$NewEpisodesTableCreateCompanionBuilder = NewEpisodesCompanion
    Function({
  required String key,
  required int showId,
  required String showName,
  required int seasonNumber,
  required int episodeNumber,
  required String episodeName,
  Value<String?> posterPath,
  required DateTime airDate,
  required DateTime detectedAt,
  Value<bool> isRead,
  Value<int> rowid,
});
typedef $$NewEpisodesTableUpdateCompanionBuilder = NewEpisodesCompanion
    Function({
  Value<String> key,
  Value<int> showId,
  Value<String> showName,
  Value<int> seasonNumber,
  Value<int> episodeNumber,
  Value<String> episodeName,
  Value<String?> posterPath,
  Value<DateTime> airDate,
  Value<DateTime> detectedAt,
  Value<bool> isRead,
  Value<int> rowid,
});

class $$NewEpisodesTableFilterComposer
    extends Composer<_$AppDatabase, $NewEpisodesTable> {
  $$NewEpisodesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
      column: $table.key, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get showId => $composableBuilder(
      column: $table.showId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get showName => $composableBuilder(
      column: $table.showName, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get seasonNumber => $composableBuilder(
      column: $table.seasonNumber, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get episodeNumber => $composableBuilder(
      column: $table.episodeNumber, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get episodeName => $composableBuilder(
      column: $table.episodeName, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get posterPath => $composableBuilder(
      column: $table.posterPath, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get airDate => $composableBuilder(
      column: $table.airDate, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get detectedAt => $composableBuilder(
      column: $table.detectedAt, builder: (column) => ColumnFilters(column));

  ColumnFilters<bool> get isRead => $composableBuilder(
      column: $table.isRead, builder: (column) => ColumnFilters(column));
}

class $$NewEpisodesTableOrderingComposer
    extends Composer<_$AppDatabase, $NewEpisodesTable> {
  $$NewEpisodesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
      column: $table.key, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get showId => $composableBuilder(
      column: $table.showId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get showName => $composableBuilder(
      column: $table.showName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get seasonNumber => $composableBuilder(
      column: $table.seasonNumber,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get episodeNumber => $composableBuilder(
      column: $table.episodeNumber,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get episodeName => $composableBuilder(
      column: $table.episodeName, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get posterPath => $composableBuilder(
      column: $table.posterPath, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get airDate => $composableBuilder(
      column: $table.airDate, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get detectedAt => $composableBuilder(
      column: $table.detectedAt, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<bool> get isRead => $composableBuilder(
      column: $table.isRead, builder: (column) => ColumnOrderings(column));
}

class $$NewEpisodesTableAnnotationComposer
    extends Composer<_$AppDatabase, $NewEpisodesTable> {
  $$NewEpisodesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<int> get showId =>
      $composableBuilder(column: $table.showId, builder: (column) => column);

  GeneratedColumn<String> get showName =>
      $composableBuilder(column: $table.showName, builder: (column) => column);

  GeneratedColumn<int> get seasonNumber => $composableBuilder(
      column: $table.seasonNumber, builder: (column) => column);

  GeneratedColumn<int> get episodeNumber => $composableBuilder(
      column: $table.episodeNumber, builder: (column) => column);

  GeneratedColumn<String> get episodeName => $composableBuilder(
      column: $table.episodeName, builder: (column) => column);

  GeneratedColumn<String> get posterPath => $composableBuilder(
      column: $table.posterPath, builder: (column) => column);

  GeneratedColumn<DateTime> get airDate =>
      $composableBuilder(column: $table.airDate, builder: (column) => column);

  GeneratedColumn<DateTime> get detectedAt => $composableBuilder(
      column: $table.detectedAt, builder: (column) => column);

  GeneratedColumn<bool> get isRead =>
      $composableBuilder(column: $table.isRead, builder: (column) => column);
}

class $$NewEpisodesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $NewEpisodesTable,
    NewEpisodeTableData,
    $$NewEpisodesTableFilterComposer,
    $$NewEpisodesTableOrderingComposer,
    $$NewEpisodesTableAnnotationComposer,
    $$NewEpisodesTableCreateCompanionBuilder,
    $$NewEpisodesTableUpdateCompanionBuilder,
    (
      NewEpisodeTableData,
      BaseReferences<_$AppDatabase, $NewEpisodesTable, NewEpisodeTableData>
    ),
    NewEpisodeTableData,
    PrefetchHooks Function()> {
  $$NewEpisodesTableTableManager(_$AppDatabase db, $NewEpisodesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NewEpisodesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NewEpisodesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NewEpisodesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> key = const Value.absent(),
            Value<int> showId = const Value.absent(),
            Value<String> showName = const Value.absent(),
            Value<int> seasonNumber = const Value.absent(),
            Value<int> episodeNumber = const Value.absent(),
            Value<String> episodeName = const Value.absent(),
            Value<String?> posterPath = const Value.absent(),
            Value<DateTime> airDate = const Value.absent(),
            Value<DateTime> detectedAt = const Value.absent(),
            Value<bool> isRead = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              NewEpisodesCompanion(
            key: key,
            showId: showId,
            showName: showName,
            seasonNumber: seasonNumber,
            episodeNumber: episodeNumber,
            episodeName: episodeName,
            posterPath: posterPath,
            airDate: airDate,
            detectedAt: detectedAt,
            isRead: isRead,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String key,
            required int showId,
            required String showName,
            required int seasonNumber,
            required int episodeNumber,
            required String episodeName,
            Value<String?> posterPath = const Value.absent(),
            required DateTime airDate,
            required DateTime detectedAt,
            Value<bool> isRead = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              NewEpisodesCompanion.insert(
            key: key,
            showId: showId,
            showName: showName,
            seasonNumber: seasonNumber,
            episodeNumber: episodeNumber,
            episodeName: episodeName,
            posterPath: posterPath,
            airDate: airDate,
            detectedAt: detectedAt,
            isRead: isRead,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$NewEpisodesTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $NewEpisodesTable,
    NewEpisodeTableData,
    $$NewEpisodesTableFilterComposer,
    $$NewEpisodesTableOrderingComposer,
    $$NewEpisodesTableAnnotationComposer,
    $$NewEpisodesTableCreateCompanionBuilder,
    $$NewEpisodesTableUpdateCompanionBuilder,
    (
      NewEpisodeTableData,
      BaseReferences<_$AppDatabase, $NewEpisodesTable, NewEpisodeTableData>
    ),
    NewEpisodeTableData,
    PrefetchHooks Function()>;
typedef $$PlayerSessionMappingsTableCreateCompanionBuilder
    = PlayerSessionMappingsCompanion Function({
  required String providerName,
  required int anilistId,
  required String providerSession,
  required DateTime updatedAt,
  Value<int> rowid,
});
typedef $$PlayerSessionMappingsTableUpdateCompanionBuilder
    = PlayerSessionMappingsCompanion Function({
  Value<String> providerName,
  Value<int> anilistId,
  Value<String> providerSession,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

class $$PlayerSessionMappingsTableFilterComposer
    extends Composer<_$AppDatabase, $PlayerSessionMappingsTable> {
  $$PlayerSessionMappingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get providerName => $composableBuilder(
      column: $table.providerName, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get anilistId => $composableBuilder(
      column: $table.anilistId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get providerSession => $composableBuilder(
      column: $table.providerSession,
      builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$PlayerSessionMappingsTableOrderingComposer
    extends Composer<_$AppDatabase, $PlayerSessionMappingsTable> {
  $$PlayerSessionMappingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get providerName => $composableBuilder(
      column: $table.providerName,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get anilistId => $composableBuilder(
      column: $table.anilistId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get providerSession => $composableBuilder(
      column: $table.providerSession,
      builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$PlayerSessionMappingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlayerSessionMappingsTable> {
  $$PlayerSessionMappingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get providerName => $composableBuilder(
      column: $table.providerName, builder: (column) => column);

  GeneratedColumn<int> get anilistId =>
      $composableBuilder(column: $table.anilistId, builder: (column) => column);

  GeneratedColumn<String> get providerSession => $composableBuilder(
      column: $table.providerSession, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$PlayerSessionMappingsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $PlayerSessionMappingsTable,
    PlayerSessionMappingData,
    $$PlayerSessionMappingsTableFilterComposer,
    $$PlayerSessionMappingsTableOrderingComposer,
    $$PlayerSessionMappingsTableAnnotationComposer,
    $$PlayerSessionMappingsTableCreateCompanionBuilder,
    $$PlayerSessionMappingsTableUpdateCompanionBuilder,
    (
      PlayerSessionMappingData,
      BaseReferences<_$AppDatabase, $PlayerSessionMappingsTable,
          PlayerSessionMappingData>
    ),
    PlayerSessionMappingData,
    PrefetchHooks Function()> {
  $$PlayerSessionMappingsTableTableManager(
      _$AppDatabase db, $PlayerSessionMappingsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlayerSessionMappingsTableFilterComposer(
                  $db: db, $table: table),
          createOrderingComposer: () =>
              $$PlayerSessionMappingsTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlayerSessionMappingsTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> providerName = const Value.absent(),
            Value<int> anilistId = const Value.absent(),
            Value<String> providerSession = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              PlayerSessionMappingsCompanion(
            providerName: providerName,
            anilistId: anilistId,
            providerSession: providerSession,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String providerName,
            required int anilistId,
            required String providerSession,
            required DateTime updatedAt,
            Value<int> rowid = const Value.absent(),
          }) =>
              PlayerSessionMappingsCompanion.insert(
            providerName: providerName,
            anilistId: anilistId,
            providerSession: providerSession,
            updatedAt: updatedAt,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$PlayerSessionMappingsTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $PlayerSessionMappingsTable,
        PlayerSessionMappingData,
        $$PlayerSessionMappingsTableFilterComposer,
        $$PlayerSessionMappingsTableOrderingComposer,
        $$PlayerSessionMappingsTableAnnotationComposer,
        $$PlayerSessionMappingsTableCreateCompanionBuilder,
        $$PlayerSessionMappingsTableUpdateCompanionBuilder,
        (
          PlayerSessionMappingData,
          BaseReferences<_$AppDatabase, $PlayerSessionMappingsTable,
              PlayerSessionMappingData>
        ),
        PlayerSessionMappingData,
        PrefetchHooks Function()>;
typedef $$UserArtworkOverridesTableCreateCompanionBuilder
    = UserArtworkOverridesCompanion Function({
  Value<int> anilistId,
  Value<String?> posterUrl,
  Value<String?> backdropUrl,
  Value<String?> bannerUrl,
  Value<String?> logoUrl,
  required DateTime updatedAt,
});
typedef $$UserArtworkOverridesTableUpdateCompanionBuilder
    = UserArtworkOverridesCompanion Function({
  Value<int> anilistId,
  Value<String?> posterUrl,
  Value<String?> backdropUrl,
  Value<String?> bannerUrl,
  Value<String?> logoUrl,
  Value<DateTime> updatedAt,
});

class $$UserArtworkOverridesTableFilterComposer
    extends Composer<_$AppDatabase, $UserArtworkOverridesTable> {
  $$UserArtworkOverridesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get anilistId => $composableBuilder(
      column: $table.anilistId, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get posterUrl => $composableBuilder(
      column: $table.posterUrl, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get backdropUrl => $composableBuilder(
      column: $table.backdropUrl, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get bannerUrl => $composableBuilder(
      column: $table.bannerUrl, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get logoUrl => $composableBuilder(
      column: $table.logoUrl, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnFilters(column));
}

class $$UserArtworkOverridesTableOrderingComposer
    extends Composer<_$AppDatabase, $UserArtworkOverridesTable> {
  $$UserArtworkOverridesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get anilistId => $composableBuilder(
      column: $table.anilistId, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get posterUrl => $composableBuilder(
      column: $table.posterUrl, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get backdropUrl => $composableBuilder(
      column: $table.backdropUrl, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get bannerUrl => $composableBuilder(
      column: $table.bannerUrl, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get logoUrl => $composableBuilder(
      column: $table.logoUrl, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
      column: $table.updatedAt, builder: (column) => ColumnOrderings(column));
}

class $$UserArtworkOverridesTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserArtworkOverridesTable> {
  $$UserArtworkOverridesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get anilistId =>
      $composableBuilder(column: $table.anilistId, builder: (column) => column);

  GeneratedColumn<String> get posterUrl =>
      $composableBuilder(column: $table.posterUrl, builder: (column) => column);

  GeneratedColumn<String> get backdropUrl => $composableBuilder(
      column: $table.backdropUrl, builder: (column) => column);

  GeneratedColumn<String> get bannerUrl =>
      $composableBuilder(column: $table.bannerUrl, builder: (column) => column);

  GeneratedColumn<String> get logoUrl =>
      $composableBuilder(column: $table.logoUrl, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$UserArtworkOverridesTableTableManager extends RootTableManager<
    _$AppDatabase,
    $UserArtworkOverridesTable,
    UserArtworkOverrideData,
    $$UserArtworkOverridesTableFilterComposer,
    $$UserArtworkOverridesTableOrderingComposer,
    $$UserArtworkOverridesTableAnnotationComposer,
    $$UserArtworkOverridesTableCreateCompanionBuilder,
    $$UserArtworkOverridesTableUpdateCompanionBuilder,
    (
      UserArtworkOverrideData,
      BaseReferences<_$AppDatabase, $UserArtworkOverridesTable,
          UserArtworkOverrideData>
    ),
    UserArtworkOverrideData,
    PrefetchHooks Function()> {
  $$UserArtworkOverridesTableTableManager(
      _$AppDatabase db, $UserArtworkOverridesTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserArtworkOverridesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserArtworkOverridesTableOrderingComposer(
                  $db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserArtworkOverridesTableAnnotationComposer(
                  $db: db, $table: table),
          updateCompanionCallback: ({
            Value<int> anilistId = const Value.absent(),
            Value<String?> posterUrl = const Value.absent(),
            Value<String?> backdropUrl = const Value.absent(),
            Value<String?> bannerUrl = const Value.absent(),
            Value<String?> logoUrl = const Value.absent(),
            Value<DateTime> updatedAt = const Value.absent(),
          }) =>
              UserArtworkOverridesCompanion(
            anilistId: anilistId,
            posterUrl: posterUrl,
            backdropUrl: backdropUrl,
            bannerUrl: bannerUrl,
            logoUrl: logoUrl,
            updatedAt: updatedAt,
          ),
          createCompanionCallback: ({
            Value<int> anilistId = const Value.absent(),
            Value<String?> posterUrl = const Value.absent(),
            Value<String?> backdropUrl = const Value.absent(),
            Value<String?> bannerUrl = const Value.absent(),
            Value<String?> logoUrl = const Value.absent(),
            required DateTime updatedAt,
          }) =>
              UserArtworkOverridesCompanion.insert(
            anilistId: anilistId,
            posterUrl: posterUrl,
            backdropUrl: backdropUrl,
            bannerUrl: bannerUrl,
            logoUrl: logoUrl,
            updatedAt: updatedAt,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (e.readTable(table), BaseReferences(db, table, e)))
              .toList(),
          prefetchHooksCallback: null,
        ));
}

typedef $$UserArtworkOverridesTableProcessedTableManager
    = ProcessedTableManager<
        _$AppDatabase,
        $UserArtworkOverridesTable,
        UserArtworkOverrideData,
        $$UserArtworkOverridesTableFilterComposer,
        $$UserArtworkOverridesTableOrderingComposer,
        $$UserArtworkOverridesTableAnnotationComposer,
        $$UserArtworkOverridesTableCreateCompanionBuilder,
        $$UserArtworkOverridesTableUpdateCompanionBuilder,
        (
          UserArtworkOverrideData,
          BaseReferences<_$AppDatabase, $UserArtworkOverridesTable,
              UserArtworkOverrideData>
        ),
        UserArtworkOverrideData,
        PrefetchHooks Function()>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$WatchHistoriesTableTableManager get watchHistories =>
      $$WatchHistoriesTableTableManager(_db, _db.watchHistories);
  $$WatchlistItemsTableTableManager get watchlistItems =>
      $$WatchlistItemsTableTableManager(_db, _db.watchlistItems);
  $$WatchlistSyncQueueTableTableManager get watchlistSyncQueue =>
      $$WatchlistSyncQueueTableTableManager(_db, _db.watchlistSyncQueue);
  $$CachedAnimesTableTableManager get cachedAnimes =>
      $$CachedAnimesTableTableManager(_db, _db.cachedAnimes);
  $$TvdbMappingsTableTableManager get tvdbMappings =>
      $$TvdbMappingsTableTableManager(_db, _db.tvdbMappings);
  $$NewEpisodesTableTableManager get newEpisodes =>
      $$NewEpisodesTableTableManager(_db, _db.newEpisodes);
  $$PlayerSessionMappingsTableTableManager get playerSessionMappings =>
      $$PlayerSessionMappingsTableTableManager(_db, _db.playerSessionMappings);
  $$UserArtworkOverridesTableTableManager get userArtworkOverrides =>
      $$UserArtworkOverridesTableTableManager(_db, _db.userArtworkOverrides);
}
