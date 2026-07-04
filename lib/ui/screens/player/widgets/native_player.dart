import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:media_kit/media_kit.dart';
import 'package:media_kit_video/media_kit_video.dart';
import 'package:screen_brightness/screen_brightness.dart';
import 'package:flutter_volume_controller/flutter_volume_controller.dart';
import 'package:wakelock_plus/wakelock_plus.dart';
import 'package:namizo/providers/settings.dart';
import 'package:namizo/theme/theme.dart';
import 'package:namizo/services/aniskip.dart';

class NativePlayer extends ConsumerStatefulWidget {
  final String url;
  final Map<String, String> headers;
  final Duration? startAt;
  final String? title;
  final String? subtitle;
  final Function(Duration position, Duration duration)? onProgress;
  final VoidCallback? onEnded;
  final VoidCallback? onBack;
  final VoidCallback? onEpisodes;

  final List<String> availableQualities;
  final String currentQuality;
  final String currentSubDub;
  final List<SkipTime> skipTimes;
  final Function(String quality)? onQualityChanged;
  final Function(String subDub)? onSubDubChanged;

  const NativePlayer({
    super.key,
    required this.url,
    required this.headers,
    this.startAt,
    this.title,
    this.subtitle,
    this.onProgress,
    this.onEnded,
    this.onBack,
    this.onEpisodes,
    required this.availableQualities,
    required this.currentQuality,
    required this.currentSubDub,
    required this.skipTimes,
    this.onQualityChanged,
    this.onSubDubChanged,
  });

  @override
  ConsumerState<NativePlayer> createState() => _NativePlayerState();
}

class _NativePlayerState extends ConsumerState<NativePlayer> {
  late final Player player;
  late final VideoController controller;
  
  bool _isPlaying = true;
  bool _showControls = true;
  bool _isLocked = false;
  Timer? _hideControlsTimer;
  double? _dragValue;
  
  Duration _position = Duration.zero;
  Duration _duration = Duration.zero;
  BoxFit _currentFit = BoxFit.contain;

  // Hardware levels
  double _volume = 0.5;
  double _brightness = 0.5;
  bool _showVolumeIndicator = false;
  bool _showBrightnessIndicator = false;
  String _seekText = '';
  bool _showSeekRipple = false;
  bool _isSeekingRight = true;
  Timer? _hideIndicatorTimer;
  bool _ignoreCurrentDrag = false;
  bool _isDraggingVolume = false;
  bool _isInIntroSegment = false;
  bool _isInOutroSegment = false;
  
  int _seekAccumulation = 0;
  Timer? _seekAccumulationTimer;

  final List<StreamSubscription> _subscriptions = [];

  @override
  void initState() {
    super.initState();
    WakelockPlus.enable();
    player = Player();
    controller = VideoController(player);

    final initialSpeed = ref.read(playbackSpeedProvider);

    player.open(
      Media(widget.url, httpHeaders: widget.headers),
      play: true,
    );

    player.setRate(initialSpeed);

    _subscriptions.addAll([
      player.stream.playing.listen((playing) {
        if (!_disposed && mounted) {
          setState(() => _isPlaying = playing);
        }
      }),
      player.stream.position.listen((position) {
        if (!_disposed && mounted) {
          setState(() => _position = position);
          widget.onProgress?.call(_position, _duration);
          _checkSkipSegments(position);
        }
      }),
      player.stream.duration.listen((duration) {
        if (!_disposed && mounted) setState(() => _duration = duration);
      }),
      player.stream.completed.listen((completed) {
        if (completed && !_disposed && mounted) {
          widget.onEnded?.call();
        }
      }),
    ]);

    if (widget.startAt != null) {
      bool hasSeeked = false;
      final sub = player.stream.position.listen((position) {
        if (!hasSeeked && position.inMilliseconds > 0 && player.state.duration.inSeconds > 0) {
          hasSeeked = true;
          player.seek(widget.startAt!);
        }
      });
      _subscriptions.add(sub);
    }

    _initHardwareLevels();
    _startHideTimer();
  }
  bool _disposed = false;

  @override
  void dispose() {
    _disposed = true;
    WakelockPlus.disable();
    try {
      widget.onProgress?.call(player.state.position, player.state.duration);
    } catch (e) {
      debugPrint('Error in onProgress during dispose: $e');
    }
    for (final s in _subscriptions) {
      s.cancel();
    }
    _subscriptions.clear();
    player.stop();
    player.dispose();
    FlutterVolumeController.updateShowSystemUI(true);
    FlutterVolumeController.removeListener();
    _hideControlsTimer?.cancel();
    _hideIndicatorTimer?.cancel();
    _seekAccumulationTimer?.cancel();
    super.dispose();
  }

  Future<void> _initHardwareLevels() async {
    try {
      _brightness = await ScreenBrightness().current;
      final vol = await FlutterVolumeController.getVolume();
      if (vol != null) _volume = vol;
      await FlutterVolumeController.updateShowSystemUI(false);
      FlutterVolumeController.addListener((volume) {
        if (mounted && !_isDraggingVolume) {
          setState(() => _volume = volume);
        }
      });
    } catch (e) {
      debugPrint('Error getting hardware levels: $e');
    }
  }

  void _startHideTimer() {
    if (_isLocked) return;
    _hideControlsTimer?.cancel();
    _hideControlsTimer = Timer(const Duration(seconds: 3), () {
      if (mounted && _isPlaying) {
        setState(() => _showControls = false);
      }
    });
  }

  void _toggleControls() {
    if (_isLocked) return;
    setState(() => _showControls = !_showControls);
    if (_showControls) {
      _startHideTimer();
    } else {
      _hideControlsTimer?.cancel();
    }
  }

  void _toggleLock() {
    setState(() {
      _isLocked = !_isLocked;
      if (_isLocked) {
        _showControls = false;
      } else {
        _showControls = true;
        _startHideTimer();
      }
    });

    final marginHorizontal = (MediaQuery.of(context).size.width - 250) / 2;
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        margin: EdgeInsets.only(bottom: 32, left: marginHorizontal, right: marginHorizontal),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        content: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(_isLocked ? Icons.lock : Icons.lock_open, color: Colors.white, size: 20),
            const SizedBox(width: 8),
            Text(
              _isLocked ? 'Screen Locked' : 'Screen Unlocked',
              style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
            ),
          ],
        ),
        duration: const Duration(seconds: 2),
        backgroundColor: const Color(0xE6000000),
      ),
    );
  }

  void _onLockedSingleTap() {
    final marginHorizontal = (MediaQuery.of(context).size.width - 250) / 2;
    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        behavior: SnackBarBehavior.floating,
        margin: EdgeInsets.only(bottom: 32, left: marginHorizontal, right: marginHorizontal),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        content: const Text(
          'Long press to unlock',
          textAlign: TextAlign.center,
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
        duration: const Duration(seconds: 2),
        backgroundColor: const Color(0xE6000000),
      ),
    );
  }

  void _onVerticalDragStart(DragStartDetails details) {
    if (_isLocked) return;
    _isDraggingVolume = false;
    final screenHeight = MediaQuery.of(context).size.height;
    final yPos = details.globalPosition.dy;
    
    if (yPos < 60 || yPos > screenHeight - 60) {
      _ignoreCurrentDrag = true;
    } else {
      _ignoreCurrentDrag = false;
    }
  }

  void _onVerticalDragUpdate(DragUpdateDetails details, bool isLeftSide) {
    if (_isLocked || _ignoreCurrentDrag) return;
    final delta = details.delta.dy;
    const sensitivity = 0.005;

    setState(() {
      if (isLeftSide) {
        _brightness = (_brightness - (delta * sensitivity)).clamp(0.0, 1.0);
        _showBrightnessIndicator = true;
        _showVolumeIndicator = false;
        ScreenBrightness().setScreenBrightness(_brightness);
      } else {
        _isDraggingVolume = true;
        _volume = (_volume - (delta * sensitivity)).clamp(0.0, 1.0);
        _showVolumeIndicator = true;
        _showBrightnessIndicator = false;
        FlutterVolumeController.setVolume(_volume);
      }
    });
  }

  void _onVerticalDragEnd(DragEndDetails details) {
    if (_isLocked) return;
    _isDraggingVolume = false;
    _hideIndicatorTimer?.cancel();
    _hideIndicatorTimer = Timer(const Duration(milliseconds: 800), () {
      if (mounted) {
        setState(() {
          _showVolumeIndicator = false;
          _showBrightnessIndicator = false;
        });
      }
    });
  }

  void _onDoubleTap(bool isRightSide) {
    if (_isLocked) return;

    if (_isSeekingRight != isRightSide || _seekAccumulation == 0) {
      _seekAccumulation = 10;
      _isSeekingRight = isRightSide;
    } else {
      _seekAccumulation += 10;
    }

    final currentPos = player.state.position;
    final newPos = isRightSide
        ? currentPos + const Duration(seconds: 10)
        : currentPos - const Duration(seconds: 10);

    player.seek(newPos);

    setState(() {
      _seekText = isRightSide ? '+${_seekAccumulation}s' : '-${_seekAccumulation}s';
      _showSeekRipple = true;
    });

    _seekAccumulationTimer?.cancel();
    _seekAccumulationTimer = Timer(const Duration(milliseconds: 800), () {
      if (mounted) {
        setState(() {
          _showSeekRipple = false;
          _seekAccumulation = 0;
        });
      }
    });
  }

  String _formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, "0");
    String twoDigitMinutes = twoDigits(duration.inMinutes.remainder(60));
    String twoDigitSeconds = twoDigits(duration.inSeconds.remainder(60));
    if (duration.inHours > 0) {
      return "${twoDigits(duration.inHours)}:$twoDigitMinutes:$twoDigitSeconds";
    }
    return "$twoDigitMinutes:$twoDigitSeconds";
  }

  Widget _buildVerticalIndicator(IconData icon, double value) {
    return Container(
      width: 40,
      height: 150,
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(icon, color: Colors.white, size: 20),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 12.0, left: 16, right: 16),
              child: RotatedBox(
                quarterTurns: 3,
                child: LinearProgressIndicator(
                  value: value,
                  backgroundColor: Colors.white24,
                  valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _showSettingsDialog() {
    _hideControlsTimer?.cancel();
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Settings Overlay',
      barrierColor: Colors.black26,
      transitionDuration: const Duration(milliseconds: 250),
      pageBuilder: (context, anim1, anim2) {
        return Align(
          alignment: Alignment.centerRight,
          child: Material(
            color: Colors.black,
            child: Container(
              width: 350,
              height: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              child: SafeArea(
                left: false,
                child: Consumer(
                  builder: (context, ref, child) {
                    final currentSpeed = ref.watch(playbackSpeedProvider);
                    final qualities = ['auto', ...widget.availableQualities];
                    final fontFamily = Theme.of(context).textTheme.bodyMedium?.fontFamily;

                    return Theme(
                      data: Theme.of(context),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
                            child: Row(
                              children: [
                                const Icon(Icons.settings, color: Colors.white, size: 24),
                                const SizedBox(width: 12),
                                Text(
                                  'Settings',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontFamily: fontFamily,
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const Spacer(),
                                IconButton(
                                  icon: const Icon(Icons.close, color: Colors.white, size: 20),
                                  onPressed: () => Navigator.pop(context),
                                ),
                              ],
                            ),
                          ),
                          const Divider(color: Colors.white24, height: 16),
                          Expanded(
                            child: ListView(
                              padding: EdgeInsets.zero,
                              children: [
                                // Playback Speed Slider
                                Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          const Icon(Icons.speed, color: Colors.white70, size: 20),
                                          const SizedBox(width: 12),
                                          Text(
                                            'PLAYBACK SPEED',
                                            style: TextStyle(
                                              color: Colors.white54,
                                              fontFamily: fontFamily,
                                              fontSize: 11,
                                              fontWeight: FontWeight.bold,
                                              letterSpacing: 1.2,
                                            ),
                                          ),
                                          const Spacer(),
                                          Text(
                                            '${currentSpeed.toStringAsFixed(2)}x',
                                            style: TextStyle(
                                              color: NamizoTheme.primary,
                                              fontFamily: fontFamily,
                                              fontSize: 13,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 8),
                                      SliderTheme(
                                        data: SliderThemeData(
                                          trackHeight: 2.0,
                                          thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 6.0),
                                          overlayShape: const RoundSliderOverlayShape(overlayRadius: 12.0),
                                          activeTrackColor: NamizoTheme.primary,
                                          inactiveTrackColor: Colors.white30,
                                          thumbColor: NamizoTheme.primary,
                                        ),
                                        child: Slider(
                                          value: currentSpeed,
                                          min: 0.5,
                                          max: 2.0,
                                          divisions: 6, // 0.5, 0.75, 1.0, 1.25, 1.5, 1.75, 2.0
                                          onChanged: (val) {
                                            ref.read(playbackSpeedProvider.notifier).setSpeed(val);
                                            player.setRate(val);
                                          },
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const Divider(color: Colors.white12, height: 8),

                                // Audio Expansion Tile
                                Theme(
                                  data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                                  child: ExpansionTile(
                                    iconColor: NamizoTheme.primary,
                                    collapsedIconColor: Colors.white54,
                                    leading: const Icon(Icons.audiotrack, color: Colors.white70),
                                    title: Text(
                                      'AUDIO',
                                      style: TextStyle(
                                        color: Colors.white54,
                                        fontFamily: fontFamily,
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 1.2,
                                      ),
                                    ),
                                    children: ['sub', 'dub'].map((pref) {
                                      final isSelected = widget.currentSubDub == pref;
                                      final label = pref == 'sub' ? 'Subtitled (Sub)' : 'Dubbed (Dub)';
                                      return ListTile(
                                        contentPadding: const EdgeInsets.symmetric(horizontal: 24.0),
                                        title: Text(
                                          label,
                                          style: TextStyle(
                                            color: isSelected ? NamizoTheme.primary : Colors.white,
                                            fontFamily: fontFamily,
                                            fontSize: 14,
                                          ),
                                        ),
                                        trailing: isSelected ? Icon(Icons.check, color: NamizoTheme.primary, size: 18) : null,
                                        onTap: () {
                                          widget.onSubDubChanged?.call(pref);
                                          Navigator.pop(context);
                                          _startHideTimer();
                                        },
                                      );
                                    }).toList(),
                                  ),
                                ),
                                
                                // Quality Expansion Tile
                                Theme(
                                  data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                                  child: ExpansionTile(
                                    iconColor: NamizoTheme.primary,
                                    collapsedIconColor: Colors.white54,
                                    leading: const Icon(Icons.high_quality, color: Colors.white70),
                                    title: Text(
                                      'QUALITY',
                                      style: TextStyle(
                                        color: Colors.white54,
                                        fontFamily: fontFamily,
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 1.2,
                                      ),
                                    ),
                                    children: qualities.map((q) {
                                      final isSelected = widget.currentQuality == q;
                                      final label = q == 'auto' ? 'Auto' : q;
                                      return ListTile(
                                        contentPadding: const EdgeInsets.symmetric(horizontal: 24.0),
                                        title: Text(
                                          label,
                                          style: TextStyle(
                                            color: isSelected ? NamizoTheme.primary : Colors.white,
                                            fontFamily: fontFamily,
                                            fontSize: 14,
                                          ),
                                        ),
                                        trailing: isSelected ? Icon(Icons.check, color: NamizoTheme.primary, size: 18) : null,
                                        onTap: () {
                                          widget.onQualityChanged?.call(q);
                                          Navigator.pop(context);
                                          _startHideTimer();
                                        },
                                      );
                                    }).toList(),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ),
          ),
        );
      },
      transitionBuilder: (context, anim1, anim2, child) {
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(1.0, 0.0),
            end: Offset.zero,
          ).animate(CurvedAnimation(parent: anim1, curve: Curves.easeInOut)),
          child: child,
        );
      },
    ).then((_) => _startHideTimer());
  }

  void _checkSkipSegments(Duration position) {
    if (widget.skipTimes.isEmpty) return;

    final opSkipList = widget.skipTimes.where((s) => s.type == 'op' || s.type == 'mixed-op');
    final opSkip = opSkipList.isNotEmpty ? opSkipList.first : null;
    final isInIntro = opSkip != null && position >= opSkip.startTime && position < opSkip.endTime;
    if (isInIntro != _isInIntroSegment) {
      setState(() {
        _isInIntroSegment = isInIntro;
      });
    }

    final edSkipList = widget.skipTimes.where((s) => s.type == 'ed' || s.type == 'mixed-ed');
    final edSkip = edSkipList.isNotEmpty ? edSkipList.first : null;
    final isInOutro = edSkip != null && position >= edSkip.startTime && position < edSkip.endTime;
    if (isInOutro != _isInOutroSegment) {
      setState(() {
        _isInOutroSegment = isInOutro;
      });
    }
  }

  void _skipIntro() {
    final opSkipList = widget.skipTimes.where((s) => s.type == 'op' || s.type == 'mixed-op');
    final opSkip = opSkipList.isNotEmpty ? opSkipList.first : null;
    if (opSkip == null) return;

    player.seek(opSkip.endTime);
    setState(() {
      _isInIntroSegment = false;
    });
  }

  void _skipOutro() {
    final edSkipList = widget.skipTimes.where((s) => s.type == 'ed' || s.type == 'mixed-ed');
    final edSkip = edSkipList.isNotEmpty ? edSkipList.first : null;
    if (edSkip == null) return;

    player.seek(edSkip.endTime);
    setState(() {
      _isInOutroSegment = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // 1. Video Layer
        Video(
          controller: controller,
          controls: NoVideoControls,
          fit: _currentFit,
        ),

        // 2. Gesture Layer
        Positioned.fill(
          child: Stack(
            children: [
              GestureDetector(
                behavior: HitTestBehavior.translucent,
                onScaleUpdate: (details) {
                  if (_isLocked) return;
                  if (details.pointerCount >= 2) {
                    if (details.scale > 1.05) {
                      setState(() => _currentFit = BoxFit.cover);
                    } else if (details.scale < 0.95) {
                      setState(() => _currentFit = BoxFit.contain);
                    }
                  }
                },
                child: Row(
                  children: [
                    Expanded(
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: _isLocked ? _onLockedSingleTap : _toggleControls,
                        onLongPress: _toggleLock,
                        onDoubleTap: _isLocked ? null : () => _onDoubleTap(false),
                        onVerticalDragStart: _isLocked ? null : _onVerticalDragStart,
                        onVerticalDragUpdate: _isLocked ? null : (d) => _onVerticalDragUpdate(d, true),
                        onVerticalDragEnd: _isLocked ? null : _onVerticalDragEnd,
                      ),
                    ),
                    Expanded(
                      child: GestureDetector(
                        behavior: HitTestBehavior.opaque,
                        onTap: _isLocked ? _onLockedSingleTap : _toggleControls,
                        onLongPress: _toggleLock,
                        onDoubleTap: _isLocked ? null : () => _onDoubleTap(true),
                        onVerticalDragStart: _isLocked ? null : _onVerticalDragStart,
                        onVerticalDragUpdate: _isLocked ? null : (d) => _onVerticalDragUpdate(d, false),
                        onVerticalDragEnd: _isLocked ? null : _onVerticalDragEnd,
                      ),
                    ),
                  ],
                ),
              ),
              
              if (_showSeekRipple)
                Positioned(
                  left: _isSeekingRight ? null : 0,
                  right: _isSeekingRight ? 0 : null,
                  top: 0,
                  bottom: 0,
                  child: Container(
                    width: MediaQuery.of(context).size.width * 0.4,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.transparent,
                          Colors.white.withValues(alpha: 0.1),
                        ],
                        begin: _isSeekingRight ? Alignment.centerLeft : Alignment.centerRight,
                        end: _isSeekingRight ? Alignment.centerRight : Alignment.centerLeft,
                      ),
                      borderRadius: BorderRadius.horizontal(
                        left: _isSeekingRight ? const Radius.circular(100) : Radius.zero,
                        right: _isSeekingRight ? Radius.zero : const Radius.circular(100),
                      ),
                    ),
                    child: Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            _isSeekingRight ? Icons.fast_forward_rounded : Icons.fast_rewind_rounded,
                            color: Colors.white,
                            size: 40,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            _seekText,
                            style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

              if (_showBrightnessIndicator)
                Align(
                  alignment: Alignment.centerLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 32.0),
                    child: _buildVerticalIndicator(Icons.brightness_6_rounded, _brightness),
                  ),
                ),

              if (_showVolumeIndicator)
                Align(
                  alignment: Alignment.centerRight,
                  child: Padding(
                    padding: const EdgeInsets.only(right: 32.0),
                    child: _buildVerticalIndicator(Icons.volume_up_rounded, _volume),
                  ),
                ),

              // Skip Intro Button
              if (_isInIntroSegment)
                Positioned(
                  right: 24,
                  bottom: _showControls && !_isLocked ? 100 : 40,
                  child: AnimatedOpacity(
                    opacity: 1.0,
                    duration: const Duration(milliseconds: 300),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: _skipIntro,
                        borderRadius: BorderRadius.circular(20),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.85),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: Colors.white24, width: 1),
                            boxShadow: const [
                              BoxShadow(
                                color: Colors.black38,
                                blurRadius: 4,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.skip_next_rounded, color: Colors.white, size: 18),
                              SizedBox(width: 6),
                              Text(
                                'Skip Intro',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),

              // Skip Ending Button
              if (_isInOutroSegment)
                Positioned(
                  right: 24,
                  bottom: _showControls && !_isLocked ? 100 : 40,
                  child: AnimatedOpacity(
                    opacity: 1.0,
                    duration: const Duration(milliseconds: 300),
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: _skipOutro,
                        borderRadius: BorderRadius.circular(20),
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.85),
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: Colors.white24, width: 1),
                            boxShadow: const [
                              BoxShadow(
                                color: Colors.black38,
                                blurRadius: 4,
                                offset: Offset(0, 2),
                              ),
                            ],
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.skip_next_rounded, color: Colors.white, size: 18),
                              SizedBox(width: 6),
                              Text(
                                'Skip Ending',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 12,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 0.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),

        // 3. UI Controls Layer
        if (_showControls && !_isLocked)
          Positioned.fill(
            child: Stack(
              children: [
                Container(color: Colors.black.withValues(alpha: 0.5)),
                // Top Bar
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: SafeArea(
                    bottom: false,
                    minimum: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 24.0),
                    child: Row(
                      children: [
                        IconButton(
                          icon: const Icon(Icons.arrow_back, color: Colors.white, size: 30),
                          onPressed: widget.onBack ?? () => Navigator.of(context).pop(),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                widget.title ?? 'Playing',
                                style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              if (widget.subtitle != null)
                                Text(
                                  widget.subtitle!,
                                  style: const TextStyle(fontSize: 12, color: Colors.white70),
                                ),
                            ],
                          ),
                        ),
                        if (widget.onEpisodes != null)
                          IconButton(
                            icon: const Icon(Icons.list, color: Colors.white, size: 28),
                            onPressed: () {
                              _startHideTimer();
                              widget.onEpisodes?.call();
                            },
                          ),
                        IconButton(
                          icon: const Icon(Icons.settings, color: Colors.white, size: 28),
                          onPressed: _showSettingsDialog,
                        ),
                      ],
                    ),
                  ),
                ),
                
                // Center Play/Pause
                Center(
                  child: IconButton(
                    iconSize: 72,
                    color: Colors.white,
                    icon: Icon(_isPlaying ? Icons.pause_circle_filled : Icons.play_circle_filled),
                    onPressed: () {
                      if (_isPlaying) {
                        player.pause();
                      } else {
                        player.play();
                      }
                      _startHideTimer();
                    },
                  ),
                ),
                
                // Bottom Controls (Progress bar)
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: SafeArea(
                    top: false,
                    minimum: const EdgeInsets.all(24.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          children: [
                            Text(
                              _formatDuration(_dragValue != null ? Duration(milliseconds: _dragValue!.toInt()) : _position),
                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: SliderTheme(
                                data: SliderThemeData(
                                  trackHeight: 4.0,
                                  thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8.0),
                                  overlayShape: const RoundSliderOverlayShape(overlayRadius: 16.0),
                                  activeTrackColor: NamizoTheme.primary,
                                  inactiveTrackColor: Colors.white30,
                                  secondaryActiveTrackColor: Colors.white70,
                                  thumbColor: NamizoTheme.primary,
                                ),
                                child: Slider(
                                  value: (_dragValue ?? _position.inMilliseconds.toDouble()).clamp(0, _duration.inMilliseconds.toDouble()),
                                  secondaryTrackValue: player.state.buffer.inMilliseconds.toDouble().clamp(0, _duration.inMilliseconds.toDouble()),
                                  max: _duration.inMilliseconds > 0 ? _duration.inMilliseconds.toDouble() : 1.0,
                                  onChanged: (value) {
                                    setState(() {
                                      _dragValue = value;
                                    });
                                    _hideControlsTimer?.cancel();
                                  },
                                  onChangeEnd: (value) {
                                    player.seek(Duration(milliseconds: value.toInt()));
                                    setState(() {
                                      _dragValue = null;
                                    });
                                    _startHideTimer();
                                  },
                                ),
                              ),
                            ),
                            const SizedBox(width: 16),
                            Text(
                              _formatDuration(_duration),
                              style: const TextStyle(color: Colors.white70, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}
