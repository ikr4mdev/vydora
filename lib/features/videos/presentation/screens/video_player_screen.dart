import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:video_player/video_player.dart';
import 'package:vydora/app/theme/app_color_scheme.dart';
import 'package:vydora/app/theme/app_typography.dart';
import 'package:vydora/features/videos/domain/entities/video_item.dart';
import 'package:vydora/features/videos/presentation/bloc/video_player/video_player_cubit.dart';
import 'package:vydora/features/videos/presentation/bloc/video_player/video_player_state.dart';
import 'package:vydora/features/videos/presentation/widgets/video_playback_controls.dart';

class VideoPlayerScreen extends StatefulWidget {
  const VideoPlayerScreen({super.key, required this.video});

  final VideoItem video;

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  double _dragOffset = 0;
  double _previousDragOffset = 0;
  bool _isDragging = false;
  bool _isDismissing = false;
  static const double _dismissThreshold = 120;
  static const double _fadeDistance = 300;

  void _onVerticalDragStart(DragStartDetails details) {
    setState(() {
      _isDragging = true;
    });
  }

  void _onVerticalDragUpdate(DragUpdateDetails details) {
    setState(() {
      _previousDragOffset = _dragOffset;
      _dragOffset = (_dragOffset + details.delta.dy)
          .clamp(0.0, double.infinity)
          .toDouble();
    });
  }

  void _onVerticalDragEnd(DragEndDetails details) {
    if (_dragOffset > _dismissThreshold) {
      setState(() {
        _isDragging = false;
        _isDismissing = true;
        _previousDragOffset = _dragOffset;
        _dragOffset = MediaQuery.sizeOf(context).height;
      });
    } else {
      setState(() {
        _isDragging = false;
        _previousDragOffset = _dragOffset;
        _dragOffset = 0.0;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<VideoPlayerCubit>(
      create: (context) => VideoPlayerCubit()..initialize(widget.video),
      child: Scaffold(
        backgroundColor: AppColorScheme.background,
        body: SizedBox.expand(
          child: GestureDetector(
            onVerticalDragStart: _onVerticalDragStart,
            onVerticalDragUpdate: _onVerticalDragUpdate,
            onVerticalDragEnd: _onVerticalDragEnd,
            onVerticalDragCancel: () {
              setState(() {
                _isDragging = false;
                _previousDragOffset = _dragOffset;
                _dragOffset = 0.0;
              });
            },
            child: TweenAnimationBuilder<double>(
              tween: Tween<double>(
                begin: _previousDragOffset,
                end: _dragOffset,
              ),
              duration: _isDismissing
                  ? const Duration(milliseconds: 220)
                  : _isDragging
                  ? Duration.zero
                  : const Duration(milliseconds: 200),
              curve: Curves.easeOut,
              onEnd: () {
                if (_isDismissing) {
                  Navigator.of(context).pop();
                }
              },
              builder: (context, animatedOffset, child) {
                final opacity = (1 - animatedOffset / _fadeDistance)
                    .clamp(0.0, 1.0)
                    .toDouble();

                return Transform.translate(
                  offset: Offset(0, animatedOffset),
                  child: Opacity(
                    opacity: opacity,
                    child: child,
                  ),
                );
              },
              child: Stack(
                children: [
                  Positioned.fill(
                    child: BlocBuilder<VideoPlayerCubit, VideoPlayerState>(
                      builder: (context, state) {
                        return switch (state.status) {
                          VideoPlayerStatus.initial => const SizedBox.shrink(),
                          VideoPlayerStatus.loading => const Center(
                            child: CircularProgressIndicator(
                              color: AppColorScheme.actionAccent,
                              strokeWidth: 2,
                            ),
                          ),
                          VideoPlayerStatus.ready => _buildReady(context),
                          VideoPlayerStatus.error => const Center(
                            child: Text(
                              'Unable to play this video.',
                              style: AppTypography.secondary,
                            ),
                          ),
                        };
                      },
                    ),
                  ),
                  const Positioned.fill(
                    child: VideoPlaybackControls(),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

Widget _buildReady(BuildContext context) {
  final controller = context.read<VideoPlayerCubit>().controller;

  if (controller == null) {
    return const SizedBox.shrink();
  }

  return ValueListenableBuilder<VideoPlayerValue>(
    valueListenable: controller,
    builder: (context, value, child) {
      return Center(
        child: AspectRatio(
          aspectRatio: value.aspectRatio,
          child: VideoPlayer(controller),
        ),
      );
    },
  );
}
