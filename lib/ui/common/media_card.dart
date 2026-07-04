import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:namizo/application/anime/provider.dart';
import 'package:namizo/domain/anime/episode.dart';
import 'package:namizo/domain/history/progress.dart';
import 'package:namizo/theme/theme.dart';
import 'package:namizo/utils/utils.dart';

class MediaCard extends ConsumerStatefulWidget {
  final WatchProgress history;

  const MediaCard({super.key, required this.history});

  @override
  ConsumerState<MediaCard> createState() => _MediaCardState();
}

class _MediaCardState extends ConsumerState<MediaCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _elevationAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 250),
      vsync: this,
    );

    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.04).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutCubic),
    );

    _elevationAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutCubic),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Widget _buildFallbackImage() {
    final resolvedPosterUrl = posterUrl(widget.history.posterPath);
    if (resolvedPosterUrl.isNotEmpty) {
      return CachedNetworkImage(
        imageUrl: resolvedPosterUrl,
        fit: BoxFit.cover,
        errorWidget: (context, url, error) => Container(
          color: NamizoTheme.surface,
          child: const Icon(
            Icons.movie,
            color: NamizoTheme.textSecondary,
            size: 36,
          ),
        ),
      );
    }
    return Container(
      color: NamizoTheme.surface,
      child: const Icon(
        Icons.movie,
        color: NamizoTheme.textSecondary,
        size: 36,
      ),
    );
  }

  Widget _buildCard({
    required BuildContext context,
    required Episode? episode,
    required bool isLoading,
  }) {
    final stillUrl = resolveImageUrl(episode?.stillPath) ?? '';
    final episodeName = episode?.episodeName;
    final hasEpisodeName = episodeName != null && episodeName.trim().isNotEmpty;
    
    final episodeInfo = widget.history.mediaType == 'tv'
        ? (hasEpisodeName
            ? 'S${widget.history.currentSeason} E${widget.history.currentEpisode} • $episodeName'
            : 'S${widget.history.currentSeason} E${widget.history.currentEpisode}')
        : 'Movie';

    return MouseRegion(
      onEnter: (_) => _animationController.forward(),
      onExit: (_) => _animationController.reverse(),
      child: GestureDetector(
        onTap: () {
          context.push(
            '/player/${widget.history.tmdbId}'
            '?season=${widget.history.currentSeason}'
            '&episode=${widget.history.currentEpisode}'
            '&type=${widget.history.mediaType}',
          );
        },
        child: AnimatedBuilder(
          animation: _animationController,
          builder: (context, child) {
            return Transform.scale(
              scale: _scaleAnimation.value,
              child: Container(
                width: 220,
                margin: const EdgeInsets.only(right: 12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Widescreen container with progress bar
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(6),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 
                              0.5 * _elevationAnimation.value,
                            ),
                            blurRadius: 15 * _elevationAnimation.value,
                            spreadRadius: 1 * _elevationAnimation.value,
                            offset: Offset(0, 6 * _elevationAnimation.value),
                          ),
                        ],
                      ),
                      child: Stack(
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(6),
                            child: AspectRatio(
                              aspectRatio: 16 / 9,
                              child: isLoading
                                  ? Container(
                                      color: NamizoTheme.surface,
                                      child: const Center(
                                        child: CircularProgressIndicator(
                                          color: NamizoTheme.primary,
                                          strokeWidth: 2.0,
                                        ),
                                      ),
                                    )
                                  : (stillUrl.isNotEmpty
                                      ? CachedNetworkImage(
                                          imageUrl: stillUrl,
                                          fit: BoxFit.cover,
                                          placeholder: (context, url) => Container(
                                            color: NamizoTheme.surface,
                                            child: const Center(
                                              child: CircularProgressIndicator(
                                                color: NamizoTheme.primary,
                                                strokeWidth: 2.0,
                                              ),
                                            ),
                                          ),
                                          errorWidget: (context, url, error) =>
                                              _buildFallbackImage(),
                                        )
                                      : _buildFallbackImage()),
                            ),
                          ),
                          // Progress bar at bottom
                          Positioned(
                            bottom: 0,
                            left: 0,
                            right: 0,
                            child: LinearProgressIndicator(
                              value: widget.history.progressPercent,
                              backgroundColor: Colors.grey.withValues(alpha: 0.3),
                              valueColor: const AlwaysStoppedAnimation<Color>(
                                NamizoTheme.primary,
                              ),
                            ),
                          ),
                          // Play icon overlay with animation
                          Positioned.fill(
                            child: AnimatedOpacity(
                              opacity: 0.4 + (0.4 * _elevationAnimation.value),
                              duration: const Duration(milliseconds: 200),
                              child: Container(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter,
                                    end: Alignment.bottomCenter,
                                    colors: [
                                      Colors.transparent,
                                      Colors.black.withValues(alpha: 0.7),
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(6),
                                ),
                                child: Icon(
                                  Icons.play_circle_fill,
                                  color: Colors.white,
                                  size: 40 + (8 * _elevationAnimation.value),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    // Title
                    Text(
                      widget.history.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 2),
                    // Episode info
                    Text(
                      episodeInfo,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: NamizoTheme.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.history.mediaType != 'tv') {
      return _buildCard(
        context: context,
        episode: null,
        isLoading: false,
      );
    }

    final episodesAsync = ref.watch(
      seasonEpisodesProvider((
        anilistId: widget.history.tmdbId,
        seasonNumber: widget.history.currentSeason,
      )),
    );

    return episodesAsync.when(
      data: (episodes) {
        Episode? episode;
        for (final ep in episodes) {
          if (ep.episodeNumber == widget.history.currentEpisode) {
            episode = ep;
            break;
          }
        }
        return _buildCard(
          context: context,
          episode: episode,
          isLoading: false,
        );
      },
      loading: () => _buildCard(
        context: context,
        episode: null,
        isLoading: true,
      ),
      error: (_, __) => _buildCard(
        context: context,
        episode: null,
        isLoading: false,
      ),
    );
  }
}
