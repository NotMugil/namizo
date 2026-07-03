import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:namizo/models/media/search_result.dart';
import 'package:namizo/models/media/season_info.dart';
import 'package:namizo/providers/services.dart';

// Selected media state
final selectedMediaProvider = StateProvider<SearchResult?>((ref) => null);

// Selected season state
final selectedSeasonProvider = StateProvider<int>((ref) => 1);

// Selected episode state
final selectedEpisodeProvider = StateProvider<int>((ref) => 1);

// Selected quality state
final selectedQualityProvider = StateProvider<String?>((ref) => null);
