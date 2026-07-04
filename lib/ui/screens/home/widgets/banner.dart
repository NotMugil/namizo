// Dart SDK
import 'dart:async';

// Flutter
import 'package:flutter/material.dart';

// Third-party packages
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';

// Project packages
import 'package:namizo/models/models.dart';
import 'package:namizo/providers/providers.dart';
import 'package:namizo/theme/theme.dart';
import 'package:namizo/utils/utils.dart';

class HeroBannerCarousel extends ConsumerStatefulWidget {
  final List<dynamic> items;
  final Map<int, String?> logos;
  final Map<int, String?> banners;

  const HeroBannerCarousel({
    super.key,
    required this.items,
    required this.logos,
    required this.banners,
  });

  @override
  ConsumerState<HeroBannerCarousel> createState() =>
      _HeroBannerCarouselState();
}

class _HeroBannerCarouselState extends ConsumerState<HeroBannerCarousel> {
  late final PageController _pageController;
  Timer? _bannerTimer;

  int _currentBannerIndex = 0;
  int _currentBannerPage = 1;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: 1);

    _bannerTimer = Timer.periodic(const Duration(seconds: 6), (_) {
      if (_pageController.hasClients && widget.items.isNotEmpty) {
        _pageController.animateToPage(
          _currentBannerPage + 1,
          duration: const Duration(milliseconds: 1200),
          curve: Curves.easeInOutCubic,
        );
      }
    });
  }

  @override
  void dispose() {
    _bannerTimer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final items = widget.items;
    if (items.isEmpty) return const HeroBannerShimmer();

    final watchlistIds =
        ref.watch(watchlistProvider).map((e) => e.id).toSet();
    final aniListStatusById =
        ref.watch(watchlistStatusByIdProvider);

    return SizedBox(
      height: 600,
      child: PageView.builder(
        controller: _pageController,
        itemCount: items.length + 2,
        onPageChanged: (index) {
          if (index == 0) {
            setState(() {
              _currentBannerIndex = items.length - 1;
              _currentBannerPage = index;
            });

            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (!_pageController.hasClients) return;
              _pageController.jumpToPage(items.length);
              if (mounted) _currentBannerPage = items.length;
            });
            return;
          }

          if (index == items.length + 1) {
            setState(() {
              _currentBannerIndex = 0;
              _currentBannerPage = index;
            });

            WidgetsBinding.instance.addPostFrameCallback((_) {
              if (!_pageController.hasClients) return;
              _pageController.jumpToPage(1);
              if (mounted) _currentBannerPage = 1;
            });
            return;
          }

          setState(() {
            _currentBannerIndex = index - 1;
            _currentBannerPage = index;
          });
        },
        itemBuilder: (context, index) {
          final content = switch (index) {
            0 => items.last,
            _ when index == items.length + 1 => items.first,
            _ => items[index - 1],
          } as Map<String, dynamic>;

          final int? mediaId = (content['id'] as num?)?.toInt();

          final String? tvdbUrl =
              mediaId != null ? widget.banners[mediaId] : null;

          final String? backdropUrl =
              (tvdbUrl?.trim().isNotEmpty == true)
                  ? tvdbUrl
                  : content['poster_path']?.toString();

          final title =
              content['title'] ?? content['name'] ?? 'Featured';

          final aniListStatus = mediaId == null
              ? null
              : aniListStatusById[mediaId];

          final isAlreadyInList = mediaId != null &&
              (watchlistIds.contains(mediaId) ||
                  aniListStatus == 'PLANNING' ||
                  aniListStatus == 'WATCHING');

          final episodeCount =
              (content['episode_count'] as num?)?.toInt();

          final year = formatYear(
            (content['first_air_date'] ??
                    content['release_date'])
                ?.toString(),
          );

          final meta = [
            if (episodeCount != null && episodeCount > 0)
              '$episodeCount eps',
            if (year.isNotEmpty) year,
          ];

          return Stack(
            children: [
              // Background: crossfade from AniList cover → TVDB banner
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 600),
                child: Container(
                  key: ValueKey(backdropUrl),
                  width: double.infinity,
                  height: double.infinity,
                  decoration: BoxDecoration(
                    image: backdropUrl != null
                        ? DecorationImage(
                            image: CachedNetworkImageProvider(backdropUrl),
                            fit: BoxFit.cover,
                          )
                        : null,
                    color: const Color(0xFF2F2F2F),
                  ),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.transparent,
                      Colors.black.withValues(alpha: 0.5),
                      const Color(0xFF141414),
                    ],
                  ),
                ),
              ),
              Positioned(
                bottom: 76,
                left: 24,
                right: 24,
                child: Column(
                  children: [
                    Builder(
                      builder: (context) {
                        final logoUrl =
                            mediaId != null
                                ? widget.logos[mediaId]
                                : null;

                        // Crossfade from text title → clearLogo image
                        return AnimatedSwitcher(
                          duration: const Duration(milliseconds: 500),
                          child: logoUrl?.isNotEmpty == true
                              ? CachedNetworkImage(
                                  key: ValueKey(logoUrl),
                                  imageUrl: logoUrl!,
                                  height: 72,
                                )
                              : Text(
                                  key: const ValueKey('title'),
                                  title.toString(),
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 24,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                        );
                      },
                    ),
                    const SizedBox(height: 14),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        _smallSquareButton(
                          icon: PhosphorIcon(
                            isAlreadyInList
                                ? PhosphorIconsFill.bookmarkSimple
                                : PhosphorIconsRegular.plus,
                            color: Colors.white,
                            size: 18,
                          ),
                          onTap: () =>
                              _toggleFeaturedWatchlist(content),
                        ),
                        const SizedBox(width: 10),
                        ElevatedButton.icon(
                          onPressed: mediaId == null
                              ? null
                              : () => context.push(
                                    '/media/$mediaId?type=tv',
                                  ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: Colors.black,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          icon: const PhosphorIcon(
                            PhosphorIconsFill.play,
                            color: Colors.black,
                            size: 16,
                          ),
                          label: const Text('Play'),
                        ),
                        const SizedBox(width: 10),
                        _smallSquareButton(
                          icon: const PhosphorIcon(
                            PhosphorIconsRegular.info,
                            color: Colors.white,
                            size: 18,
                          ),
                          onTap: mediaId == null
                              ? null
                              : () => context.push(
                                    '/media/$mediaId?type=tv',
                                  ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              Positioned(
                bottom: 30,
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    items.length,
                    (i) => AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      margin:
                          const EdgeInsets.symmetric(horizontal: 3),
                      width: _currentBannerIndex == i ? 7 : 5,
                      height: _currentBannerIndex == i ? 7 : 5,
                      decoration: BoxDecoration(
                        color: _currentBannerIndex == i
                            ? NamizoTheme.primary
                            : Colors.white38,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _toggleFeaturedWatchlist(
      Map<String, dynamic> content) async {
    final watchlistService = ref.read(watchlistServiceProvider);
    final aniListService = ref.read(aniListServiceProvider);

    final hasAniListLogin =
        ref.read(aniListViewerProvider).valueOrNull != null;

    final mediaId = content['id'] as int?;
    if (mediaId == null) return;

    await watchlistService.addToWatchlist(
      WatchlistItem(
        id: mediaId,
        title: content['title'] ?? content['name'] ?? 'Unknown',
        mediaType: 'tv',
        addedAt: DateTime.now(),
      ),
    );

    if (hasAniListLogin) {
      await aniListService.addToPlanningByMalId(mediaId);
    }

    ref.read(watchlistRefreshProvider.notifier).refresh();
  }
}

class HeroBannerShimmer extends StatelessWidget {
  const HeroBannerShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 600,
      color: const Color(0xFF2F2F2F),
      child: const Center(
        child: CircularProgressIndicator(
          color: NamizoTheme.primary,
        ),
      ),
    );
  }
}

Widget _smallSquareButton({
  required Widget icon,
  required VoidCallback? onTap,
}) {
  return Material(
    color: const Color(0x30FFFFFF),
    borderRadius: BorderRadius.circular(10),
    child: InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: SizedBox(width: 38, height: 38, child: Center(child: icon)),
    ),
  );
}
