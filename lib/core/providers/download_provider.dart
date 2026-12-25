import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/download_service.dart';

final downloadServiceProvider = Provider<DownloadService>((ref) {
  return DownloadService();
});

class DownloadState {
  final List<Map<String, dynamic>> videos;
  final bool isLoading;
  final Map<String, double> progress;
  final Map<String, String> errors;
  final Set<String> downloadingIds;
  final Set<String> downloadedIds;

  const DownloadState({
    this.videos = const [],
    this.isLoading = false,
    this.progress = const {},
    this.errors = const {},
    this.downloadingIds = const {},
    this.downloadedIds = const {},
  });

  DownloadState copyWith({
    List<Map<String, dynamic>>? videos,
    bool? isLoading,
    Map<String, double>? progress,
    Map<String, String>? errors,
    Set<String>? downloadingIds,
    Set<String>? downloadedIds,
  }) {
    return DownloadState(
      videos: videos ?? this.videos,
      isLoading: isLoading ?? this.isLoading,
      progress: progress ?? this.progress,
      errors: errors ?? this.errors,
      downloadingIds: downloadingIds ?? this.downloadingIds,
      downloadedIds: downloadedIds ?? this.downloadedIds,
    );
  }

  bool isDownloading(String videoId) => downloadingIds.contains(videoId);
  bool isDownloaded(String videoId) => downloadedIds.contains(videoId);
  double getProgress(String videoId) => progress[videoId] ?? 0.0;
  String? getError(String videoId) => errors[videoId];
}

class DownloadsNotifier extends StateNotifier<DownloadState> {
  final DownloadService _service;

  DownloadsNotifier(this._service) : super(const DownloadState()) {
    loadDownloads();
  }

  void loadDownloads() {
    final videos = _service.getDownloadedVideos();
    final ids = videos.map((v) => v['id'] as String).toSet();
    state = state.copyWith(videos: videos, downloadedIds: ids);
  }

  Future<bool> addDownload(Map<String, dynamic> video) async {
    final videoId = video['id'] as String;

    state = state.copyWith(
      downloadingIds: {...state.downloadingIds, videoId},
      errors: Map<String, String>.from(state.errors)..remove(videoId),
    );

    debugPrint('DownloadsNotifier: Starting download for $videoId');

    final result = await _service.addDownload(
      video,
      onProgress: (progress) {
        if (mounted) {
          state = state.copyWith(
            progress: Map<String, double>.from(state.progress)
              ..[videoId] = progress,
          );
        }
      },
    );

    if (mounted) {
      state = state.copyWith(
        progress: Map<String, double>.from(state.progress)..remove(videoId),
        downloadingIds: {...state.downloadingIds}..remove(videoId),
      );

      if (!result) {
        state = state.copyWith(
          errors: Map<String, String>.from(state.errors)
            ..[videoId] = 'Download failed. Check your connection and try again.',
        );
      }
    }

    if (result) loadDownloads();
    return result;
  }

  Future<bool> removeDownload(String videoId) async {
    final result = await _service.removeDownload(videoId);
    if (result) loadDownloads();
    return result;
  }

  bool isDownloaded(String videoId) {
    return _service.isDownloaded(videoId);
  }

  String? getLocalPath(String videoId) {
    return _service.getLocalPath(videoId);
  }

  Future<void> clearAll() async {
    await _service.clearAll();
    loadDownloads();
  }
}

final downloadsNotifierProvider =
    StateNotifierProvider<DownloadsNotifier, DownloadState>((ref) {
  return DownloadsNotifier(ref.watch(downloadServiceProvider));
});
