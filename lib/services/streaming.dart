import 'package:namizo/models/media/search_result.dart';
import 'package:namizo/models/media/stream_result.dart';
import 'package:namizo/services/scrapers/animepahe_scraper.dart';

/// Service for fetching animepahe direct streaming URLs.
class StreamingService {
  final AnimepaheScraperService _animepaheScraper;

  StreamingService(this._animepaheScraper);

  Future<StreamResult?> fetchStreamUrl({
    required SearchResult media,
    int season = 1,
    int episode = 1,
    String? preferredQuality,
    int providerIndex = 0,
    bool autoSkipIntro = true,
    String subDubPreference = 'sub',
  }) async {
    try {
      final title = media.title ?? media.name ?? '';
      return await _animepaheScraper.fetchStreamUrl(
        title,
        season,
        episode,
        subDub: subDubPreference,
      );
    } catch (_) {
      return null;
    }
  }

  static int getTotalProviders({SearchResult? media}) {
    return 1;
  }

  static String getProviderName(int index, {SearchResult? media}) {
    return 'AnimePahe';
  }

  static bool isDirectStream(int providerIndex, {SearchResult? media}) {
    return false;
  }
}
