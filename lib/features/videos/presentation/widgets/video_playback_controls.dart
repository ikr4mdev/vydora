import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:video_player/video_player.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_spacing.dart';
import 'package:vydora/app/theme/app_typography.dart';
import 'package:vydora/features/videos/presentation/bloc/video_player/video_player_cubit.dart';
import 'package:vydora/features/videos/presentation/bloc/video_player/video_player_state.dart';
import 'package:vydora/features/videos/presentation/utils/video_sorter.dart';

class VideoPlaybackControls extends StatefulWidget {
  const VideoPlaybackControls({super.key});

  @override
  State<VideoPlaybackControls> createState() => _VideoPlaybackControlsState();
}

class _VideoPlaybackControlsState extends State<VideoPlaybackControls> {
  Offset? _tapPosition;
  bool _showControls = true;
  double? _dragPosition;
  Timer? _hideControlsTimer;
  static const Duration _controlsHideDelay = Duration(seconds: 3);

  void _scheduleHideControls() {
    _hideControlsTimer?.cancel();
    _hideControlsTimer = Timer(_controlsHideDelay, () {
      if (!mounted) return;

      final cubit = context.read<VideoPlayerCubit>();
      if (cubit.state.status != VideoPlayerStatus.ready) return;
      if (!(cubit.controller?.value.isPlaying ?? false)) return;

      setState(() {
        _showControls = false;
      });
    });
  }

  VideoPlayerController? _listenedController;

  void _attachControllerListener(VideoPlayerController controller) {
    if (_listenedController == controller) return;

    _listenedController?.removeListener(_onVideoValueChanged);
    _listenedController = controller;
    controller.addListener(_onVideoValueChanged);
  }

  void _onVideoValueChanged() {
    final controller = _listenedController;

    if (controller == null || !controller.value.isCompleted) {
      return;
    }

    _hideControlsTimer?.cancel();

    if (!_showControls && mounted) {
      setState(() {
        _showControls = true;
      });
    }
  }

  Future<void> _togglePlayback() async {
    final cubit = context.read<VideoPlayerCubit>();

    final controller = cubit.controller;
    if (controller != null && controller.value.isCompleted) {
      await controller.seekTo(Duration.zero);
    }

    await cubit.togglePlayback();

    if (!mounted) return;

    final isPlaying = controller?.value.isPlaying ?? false;

    if (isPlaying) {
      _scheduleHideControls();
    } else {
      _hideControlsTimer?.cancel();
      if (!_showControls) {
        setState(() {
          _showControls = true;
        });
      }
    }
  }

  void _detachControllerListener() {
    _listenedController?.removeListener(_onVideoValueChanged);
    _listenedController = null;
  }

  Widget _buildProgressBar(VideoPlayerValue value) {
    final cubit = context.read<VideoPlayerCubit>();

    final maxDuration = value.duration.inMilliseconds > 0
        ? value.duration.inMilliseconds.toDouble()
        : 1.0;

    final currentPosition = value.position.inMilliseconds
        .toDouble()
        .clamp(0.0, maxDuration)
        .toDouble();

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
      child: Column(
        children: [
          SliderTheme(
            data: SliderTheme.of(context).copyWith(
              activeTrackColor: AppColorScheme.actionAccent,
              inactiveTrackColor: AppColorScheme.outlineVariant,
              thumbColor: AppColorScheme.actionAccent,
              trackHeight: 3.0,
              overlayColor: AppColorScheme.actionAccent.withValues(alpha: 0.12),
              thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 5.0),
              overlayShape: const RoundSliderOverlayShape(overlayRadius: 12),
            ),
            child: Slider(
              value: (_dragPosition ?? currentPosition)
                  .clamp(0.0, maxDuration)
                  .toDouble(),
              min: 0.0,
              max: maxDuration,
              onChanged: (newPosition) {
                setState(() => _dragPosition = newPosition);
              },
              onChangeStart: (_) {
                _hideControlsTimer?.cancel();
              },
              onChangeEnd: (newPosition) {
                cubit.seekTo(Duration(milliseconds: newPosition.round()));
                setState(() => _dragPosition = null);

                if (cubit.controller?.value.isPlaying ?? false) {
                  _scheduleHideControls();
                }
              },
            ),
          ),

          const SizedBox(height: AppSpacing.xs),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                formatDuration(value.position),
                style: AppTypography.label.copyWith(
                  color: AppColorScheme.onSurfaceVariant,
                ),
              ),
              Text(
                formatDuration(value.duration),
                style: AppTypography.label.copyWith(
                  color: AppColorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _hideControlsTimer?.cancel();
    _listenedController?.removeListener(_onVideoValueChanged);
    _listenedController = null;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<VideoPlayerCubit, VideoPlayerState>(
      listener: (context, state) {
        if (state.status == VideoPlayerStatus.ready) {
          final controller = context.read<VideoPlayerCubit>().controller;
          if (controller != null) {
            _attachControllerListener(controller);
          }
        } else if (state.status == VideoPlayerStatus.loading) {
          _dragPosition = null;
          _tapPosition = null;
          _detachControllerListener();
          _hideControlsTimer?.cancel();
          if (!_showControls) {
            setState(() {
              _showControls = true;
            });
          }
        }
      },

      child: BlocBuilder<VideoPlayerCubit, VideoPlayerState>(
        builder: (context, state) {
          if (state.status != VideoPlayerStatus.ready) {
            return const SizedBox.shrink();
          }

          final cubit = context.read<VideoPlayerCubit>();
          final controller = cubit.controller;
          if (controller == null) {
            return const SizedBox.shrink();
          }

          return ValueListenableBuilder<VideoPlayerValue>(
            valueListenable: controller,
            builder: (context, value, child) {
              final iconButton = value.isCompleted
                  ? Icons.replay_rounded
                  : value.isPlaying
                  ? Icons.pause_rounded
                  : Icons.play_arrow_rounded;

              return GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: () {
                  if (!_showControls) {
                    setState(() {
                      _showControls = true;
                    });
                  }

                  if (value.isPlaying) {
                    _scheduleHideControls();
                  }
                },
                onDoubleTap: () {
                  final tapPosition = _tapPosition;
                  if (tapPosition == null) return;

                  final width = context.size?.width;
                  if (width == null || width == 0) return;

                  if (tapPosition.dx < width / 2) {
                    cubit.skipBackward();
                  } else {
                    cubit.skipForward();
                  }

                  if (!_showControls) {
                    setState(() {
                      _showControls = true;
                    });
                  }

                  _scheduleHideControls();
                },
                onDoubleTapDown: (details) {
                  _tapPosition = details.localPosition;
                },
                child: SizedBox.expand(
                  child: Stack(
                    children: [
                      if (_showControls)
                        Center(
                          child: IconButton(
                            onPressed: _togglePlayback,
                            iconSize: 48,
                            color: AppColorScheme.onSurface,
                            icon: Icon(iconButton),
                          ),
                        ),

                      if (_showControls)
                        Positioned(
                          left: 0,
                          right: 0,
                          bottom: 0,
                          child: SafeArea(
                            child: _buildProgressBar(value),
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
