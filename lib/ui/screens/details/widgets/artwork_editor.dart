import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:phosphoricons_flutter/phosphoricons_flutter.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:drift/drift.dart' hide Column;
import 'package:namizo/models/tvdb/tvdb_models.dart';
import 'package:namizo/di/datasources.dart';
import 'package:namizo/di/database.dart';
import 'package:namizo/cache/database.dart';
import 'package:namizo/theme/theme.dart';
import 'package:namizo/ui/design_system/toast.dart';

class ArtworkEditorBottomSheet extends ConsumerStatefulWidget {
  final int mediaId;
  final int malId;
  final String title;

  const ArtworkEditorBottomSheet({
    super.key,
    required this.mediaId,
    required this.malId,
    required this.title,
  });

  @override
  ConsumerState<ArtworkEditorBottomSheet> createState() =>
      _ArtworkEditorBottomSheetState();
}

class _ArtworkEditorBottomSheetState
    extends ConsumerState<ArtworkEditorBottomSheet>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  bool _isLoading = true;
  List<TvdbArtworkItem> _artworks = [];
  UserArtworkOverrideData? _currentOverride;
  String? _error;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 4, vsync: this);
    _loadData();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    try {
      final tvdb = ref.read(animeTvdbDataSourceProvider);
      final dao = ref.read(animeDaoProvider);

      final List<dynamic> results = await Future.wait([
        tvdb.getAllArtworkForMalId(widget.malId),
        dao.getUserArtworkOverride(widget.mediaId),
      ]);

      setState(() {
        _artworks = results[0] as List<TvdbArtworkItem>;
        _currentOverride = results[1] as UserArtworkOverrideData?;
        _isLoading = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _isLoading = false;
      });
    }
  }

  List<TvdbArtworkItem> _getItemsForType(String type) {
    return _artworks.where((a) => a.type == type).toList();
  }

  Future<void> _selectArtwork(String type, String url) async {
    final dao = ref.read(animeDaoProvider);
    final current = _currentOverride ??
        UserArtworkOverrideData(
          anilistId: widget.mediaId,
          posterUrl: null,
          backdropUrl: null,
          bannerUrl: null,
          logoUrl: null,
          updatedAt: DateTime.now(),
        );

    UserArtworkOverrideData updated;
    switch (type) {
      case 'poster':
        updated = current.copyWith(posterUrl: Value(url), updatedAt: DateTime.now());
        break;
      case 'banner':
        updated = current.copyWith(bannerUrl: Value(url), updatedAt: DateTime.now());
        break;
      case 'background':
        updated = current.copyWith(backdropUrl: Value(url), updatedAt: DateTime.now());
        break;
      case 'clearlogo':
        updated = current.copyWith(logoUrl: Value(url), updatedAt: DateTime.now());
        break;
      default:
        return;
    }

    await dao.saveUserArtworkOverride(updated);
    setState(() {
      _currentOverride = updated;
    });

    if (mounted) {
      AppToast.show(
        context: context,
        message: 'Artwork updated successfully!',
        icon: PhosphorIconsRegular.checkCircle,
        accent: const Color(0xFF10B981),
      );
    }
  }

  Future<void> _resetArtwork(String type) async {
    final dao = ref.read(animeDaoProvider);
    if (_currentOverride == null) return;

    UserArtworkOverrideData updated;
    switch (type) {
      case 'poster':
        updated = _currentOverride!.copyWith(posterUrl: Value(null), updatedAt: DateTime.now());
        break;
      case 'banner':
        updated = _currentOverride!.copyWith(bannerUrl: Value(null), updatedAt: DateTime.now());
        break;
      case 'background':
        updated = _currentOverride!.copyWith(backdropUrl: Value(null), updatedAt: DateTime.now());
        break;
      case 'clearlogo':
        updated = _currentOverride!.copyWith(logoUrl: Value(null), updatedAt: DateTime.now());
        break;
      default:
        return;
    }

    if (updated.posterUrl == null &&
        updated.bannerUrl == null &&
        updated.backdropUrl == null &&
        updated.logoUrl == null) {
      await dao.deleteUserArtworkOverride(widget.mediaId);
      setState(() {
        _currentOverride = null;
      });
    } else {
      await dao.saveUserArtworkOverride(updated);
      setState(() {
        _currentOverride = updated;
      });
    }

    if (mounted) {
      AppToast.show(
        context: context,
        message: 'Reset to default artwork.',
        icon: PhosphorIconsRegular.arrowCounterClockwise,
        accent: const Color(0xFF3B82F6),
      );
    }
  }

  Future<void> _resetAll() async {
    final dao = ref.read(animeDaoProvider);
    await dao.deleteUserArtworkOverride(widget.mediaId);
    setState(() {
      _currentOverride = null;
    });

    if (mounted) {
      AppToast.show(
        context: context,
        message: 'All artwork reset to default.',
        icon: PhosphorIconsRegular.arrowCounterClockwise,
        accent: const Color(0xFF3B82F6),
      );
    }
  }

  String? _getCurrentUrlForType(String type) {
    if (_currentOverride == null) return null;
    switch (type) {
      case 'poster':
        return _currentOverride!.posterUrl;
      case 'banner':
        return _currentOverride!.bannerUrl;
      case 'background':
        return _currentOverride!.backdropUrl;
      case 'clearlogo':
        return _currentOverride!.logoUrl;
      default:
        return null;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.sizeOf(context).height * 0.75,
      decoration: const BoxDecoration(
        color: Color(0xFF0D0F14),
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      child: Column(
        children: [
          // Handle bar
          const SizedBox(height: 12),
          Container(
            width: 48,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.white24,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          const SizedBox(height: 16),

          // Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Customize Artwork',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        widget.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
                if (_currentOverride != null)
                  TextButton.icon(
                    onPressed: _resetAll,
                    icon: const Icon(PhosphorIconsRegular.arrowCounterClockwise, size: 16),
                    label: const Text('Reset All'),
                    style: TextButton.styleFrom(
                      foregroundColor: NamizoTheme.primary,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // TabBar
          TabBar(
            controller: _tabController,
            isScrollable: false,
            indicatorColor: NamizoTheme.primary,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.white38,
            labelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
            tabs: const [
              Tab(text: 'Posters'),
              Tab(text: 'Banners'),
              Tab(text: 'Backdrops'),
              Tab(text: 'Logos'),
            ],
          ),

          // Content
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _error != null
                    ? Center(child: Text('Error loading artwork: $_error', style: const TextStyle(color: Colors.white70)))
                    : TabBarView(
                        controller: _tabController,
                        children: [
                          _buildGrid('poster'),
                          _buildGrid('banner'),
                          _buildGrid('background'),
                          _buildGrid('clearlogo'),
                        ],
                      ),
          ),
        ],
      ),
    );
  }

  Widget _buildGrid(String type) {
    final items = _getItemsForType(type);
    final currentSelected = _getCurrentUrlForType(type);

    if (items.isEmpty) {
      return const Center(
        child: Text(
          'No artwork of this type found on TVDB.',
          style: TextStyle(color: Colors.white38),
        ),
      );
    }

    final double aspectRatio = switch (type) {
      'poster' => 2 / 3,
      'banner' => 16 / 4.5,
      'background' => 16 / 9,
      'clearlogo' => 16 / 9,
      _ => 1,
    };

    final int crossAxisCount = switch (type) {
      'poster' => 3,
      'banner' => 1,
      'background' => 2,
      'clearlogo' => 2,
      _ => 2,
    };

    return GridView.builder(
      padding: const EdgeInsets.all(24),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: crossAxisCount,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: aspectRatio,
      ),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        final isSelected = currentSelected == item.url;

        return Stack(
          fit: StackFit.expand,
          children: [
            GestureDetector(
              onTap: () => _selectArtwork(type, item.url),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Container(
                  color: const Color(0xFF1E222B),
                  child: CachedNetworkImage(
                    imageUrl: item.thumbnailUrl,
                    fit: type == 'clearlogo' ? BoxFit.contain : BoxFit.cover,
                    placeholder: (context, url) => const Center(
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                    errorWidget: (context, url, error) => const Icon(
                      PhosphorIconsRegular.imageSquare,
                      color: Colors.white24,
                    ),
                  ),
                ),
              ),
            ),
            if (isSelected)
              Positioned(
                top: 8,
                right: 8,
                child: Container(
                  padding: const EdgeInsets.all(4),
                  decoration: const BoxDecoration(
                    color: NamizoTheme.primary,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    PhosphorIconsRegular.check,
                    color: Colors.black,
                    size: 14,
                  ),
                ),
              ),
            if (isSelected)
              Positioned(
                bottom: 8,
                right: 8,
                child: GestureDetector(
                  onTap: () => _resetArtwork(type),
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.6),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      PhosphorIconsRegular.arrowCounterClockwise,
                      color: Colors.white,
                      size: 14,
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}
