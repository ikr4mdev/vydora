import 'dart:io';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:vydora/features/videos/domain/entities/video_item.dart';
import 'package:vydora/features/videos/presentation/bloc/video_player/video_player_state.dart';
import 'package:video_player/video_player.dart';

final class VideoPlayerCubit extends Cubit<VideoPlayerState> {
  VideoPlayerCubit() : super(const VideoPlayerState.initial());

  VideoPlayerController? _controller;
  VideoPlayerController? get controller => _controller;

  final Set<Future<void>> _initializations = {};

  int _initializationId = 0;
  bool _isClosing = false;

  static const Duration _skipInterval = Duration(seconds: 10);

  // video initialize

  Future<void> initialize(VideoItem video) async {
    if (_isClosing || isClosed) return;

    _initializationId++;
    final requestId = _initializationId;

    emit(
      const VideoPlayerState(status: VideoPlayerStatus.loading),
    );

    final future = _initializeController(requestId, video);
    _initializations.add(future);

    try {
      await future;
    } finally {
      _initializations.remove(future);
    }
  }

  Future<void> _initializeController(int requestId, VideoItem video) async {
    VideoPlayerController? controller;

    try {
      final previous = _controller;
      _controller = null;

      await _disposeControllerSafely(previous);

      if (requestId != _initializationId || isClosed) {
        return;
      }

      controller = VideoPlayerController.file(File(video.filePath));

      await controller.initialize();

      if (requestId != _initializationId || isClosed) {
        await _disposeControllerSafely(controller);
        controller = null;

        return;
      }

      _controller = controller;

      emit(const VideoPlayerState(status: VideoPlayerStatus.ready));
      await controller.play();
    } catch (_) {
      await _disposeControllerSafely(controller);
      controller = null;

      if (requestId != _initializationId || isClosed) {
        return;
      }

      emit(const VideoPlayerState(status: VideoPlayerStatus.error));
    }
  }

  Future<void> _disposeControllerSafely(
    VideoPlayerController? controller,
  ) async {
    try {
      await controller?.dispose();
    } catch (_) {}
  }

  // Play / Pause
  Future<void> togglePlayback() async {
    if (_controller == null || isClosed || _isClosing) {
      return;
    }

    final controller = _controller!;

    if (controller.value.isPlaying) {
      await controller.pause();
    } else {
      await controller.play();
    }
  }

  Future<void> seekTo(Duration position) async {
    if (_controller == null || isClosed || _isClosing) {
      return;
    }

    final controller = _controller!;
    final duration = controller.value.duration;

    final clampedPosition = position < Duration.zero
        ? Duration.zero
        : (position > duration ? duration : position);

    await controller.seekTo(clampedPosition);
  }

  Future<void> skipForward() => seekTo(
    (_controller?.value.position ?? Duration.zero) + _skipInterval,
  );

  Future<void> skipBackward() => seekTo(
    (_controller?.value.position ?? Duration.zero) - _skipInterval,
  );

  @override
  Future<void> close() async {
    _isClosing = true;

    _initializationId++;

    try {
      await Future.wait(_initializations.toList());

      final controller = _controller;
      _controller = null;

      await controller?.dispose();
    } finally {
      await super.close();
    }
  }
}
