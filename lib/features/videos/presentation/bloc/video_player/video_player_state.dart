enum VideoPlayerStatus {
  initial,
  loading,
  ready,
  error,
}

final class VideoPlayerState {
  final VideoPlayerStatus status;

  const VideoPlayerState({required this.status});

  const VideoPlayerState.initial() : status = VideoPlayerStatus.initial;
}
