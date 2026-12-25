import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:dio/dio.dart';
import '../../data/models/video_model.dart';
import '../../data/repositories/video_repository.dart';
import '../../../../core/services/cache_service.dart';
import '../../../../core/services/dio_client.dart';
import '../../../../core/services/youtube_api_service.dart';

/// Dio Client Provider (with retry + timeout)
final dioClientProvider = Provider<Dio>((ref) {
  return DioClient().dio;
});

/// YouTube API Service Provider
final youtubeApiProvider = Provider<YouTubeApiService>((ref) {
  final dio = ref.watch(dioClientProvider);
  return YouTubeApiService(dio);
});

/// Video Repository Provider
final videoRepositoryProvider = Provider<VideoRepository>((ref) {
  final api = ref.watch(youtubeApiProvider);
  return VideoRepository(api);
});

/// Videos State
class VideosState {
  final List<VideoModel> videos;
  final bool isLoading;
  final String? error;

  const VideosState({
    this.videos = const [],
    this.isLoading = false,
    this.error,
  });

  VideosState copyWith({
    List<VideoModel>? videos,
    bool? isLoading,
    String? error,
  }) {
    return VideosState(
      videos: videos ?? this.videos,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

/// Videos Notifier
/// Manages video list state with in-memory TTL cache
class VideosNotifier extends StateNotifier<VideosState> {
  final Ref ref;

  VideosNotifier(this.ref) : super(const VideosState());

  Future<void> loadVideos(String category) async {
    state = state.copyWith(isLoading: true, error: null);

    // Check Hive cache first
    final cacheService = ref.read(cacheServiceProvider);
    final cachedVideos = cacheService.getCachedVideos(category);

    if (cachedVideos != null && cachedVideos.isNotEmpty) {
      if (mounted) state = state.copyWith(isLoading: false, videos: cachedVideos);
      // Refresh in background (in-memory TTL cache handles dedup)
      _refreshVideos(category, cacheService);
      return;
    }

    final repository = ref.read(videoRepositoryProvider);
    final result = await repository.getVideos(category);

    if (!mounted) return;

    result.fold(
      (failure) => state = state.copyWith(isLoading: false, error: failure.message),
      (videos) async {
        await cacheService.cacheVideos(category, videos);
        if (mounted) state = state.copyWith(isLoading: false, videos: videos);
      },
    );
  }

  Future<void> _refreshVideos(String category, CacheService cacheService) async {
    final repository = ref.read(videoRepositoryProvider);
    final result = await repository.getVideos(category);
    result.fold((_) {}, (videos) async {
      await cacheService.cacheVideos(category, videos);
      if (mounted) state = state.copyWith(videos: videos);
    });
  }
}

/// Popular Videos Notifier
class PopularVideosNotifier extends StateNotifier<VideosState> {
  final Ref ref;

  PopularVideosNotifier(this.ref) : super(const VideosState());

  Future<void> loadPopularVideos() async {
    state = state.copyWith(isLoading: true, error: null);

    const cacheKey = 'popular_videos';
    final cacheService = ref.read(cacheServiceProvider);
    final cachedVideos = cacheService.getCachedVideos(cacheKey);

    if (cachedVideos != null && cachedVideos.isNotEmpty) {
      if (mounted) state = state.copyWith(isLoading: false, videos: cachedVideos);
      return;
    }

    final repository = ref.read(videoRepositoryProvider);
    final result = await repository.getPopularVideos();

    if (!mounted) return;

    result.fold(
      (failure) => state = state.copyWith(isLoading: false, error: failure.message),
      (videos) async {
        await cacheService.cacheVideos(cacheKey, videos);
        if (mounted) state = state.copyWith(isLoading: false, videos: videos);
      },
    );
  }
}

/// Search Videos Notifier
class SearchVideosNotifier extends StateNotifier<VideosState> {
  final Ref ref;

  SearchVideosNotifier(this.ref) : super(const VideosState());

  Future<void> searchVideos(String query) async {
    if (query.isEmpty) {
      state = const VideosState();
      return;
    }

    state = state.copyWith(isLoading: true, error: null);

    try {
      final repository = ref.read(videoRepositoryProvider);
      final result = await repository.searchVideos(query);

      if (!mounted) return;

      result.fold(
        (failure) => state = state.copyWith(isLoading: false, error: failure.message),
        (videos) => state = state.copyWith(isLoading: false, videos: videos),
      );
    } catch (e) {
      if (mounted) state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}

/// Playlist Videos Notifier
class PlaylistVideosNotifier extends StateNotifier<VideosState> {
  final Ref ref;

  PlaylistVideosNotifier(this.ref) : super(const VideosState());

  String _currentPlaylistId = '';

  void reset() {
    _currentPlaylistId = '';
    state = const VideosState();
  }

  Future<void> loadPlaylistVideos(String playlistId) async {
    if (playlistId != _currentPlaylistId) {
      _currentPlaylistId = playlistId;
      state = const VideosState(isLoading: true);
    } else {
      state = state.copyWith(isLoading: true, error: null);
    }

    try {
      final cacheService = ref.read(cacheServiceProvider);
      final cachedVideos = cacheService.getCachedVideos(playlistId);

      if (cachedVideos != null && cachedVideos.isNotEmpty) {
        if (mounted) state = state.copyWith(isLoading: false, videos: cachedVideos);
        return;
      }

      final repository = ref.read(videoRepositoryProvider);
      final result = await repository.getPlaylistVideos(playlistId);

      if (!mounted) return;

      result.fold(
        (failure) => state = state.copyWith(isLoading: false, error: failure.message),
        (videos) async {
          await cacheService.cacheVideos(playlistId, videos);
          if (mounted) state = state.copyWith(isLoading: false, videos: videos);
        },
      );
    } catch (e) {
      if (mounted) state = state.copyWith(isLoading: false, error: e.toString());
    }
  }
}

/// Videos State Provider
final videosNotifierProvider =
    StateNotifierProvider<VideosNotifier, VideosState>((ref) {
  return VideosNotifier(ref);
});

/// Popular Videos State Provider
final popularVideosNotifierProvider =
    StateNotifierProvider<PopularVideosNotifier, VideosState>((ref) {
  return PopularVideosNotifier(ref);
});

/// Search Videos State Provider
final searchVideosNotifierProvider =
    StateNotifierProvider<SearchVideosNotifier, VideosState>((ref) {
  return SearchVideosNotifier(ref);
});

/// Playlist Videos State Provider
final playlistVideosNotifierProvider =
    StateNotifierProvider<PlaylistVideosNotifier, VideosState>((ref) {
  return PlaylistVideosNotifier(ref);
});

/// Playlists State
class PlaylistsState {
  final List<PlaylistModel> playlists;
  final bool isLoading;
  final String? error;

  const PlaylistsState({
    this.playlists = const [],
    this.isLoading = false,
    this.error,
  });

  PlaylistsState copyWith({
    List<PlaylistModel>? playlists,
    bool? isLoading,
    String? error,
  }) {
    return PlaylistsState(
      playlists: playlists ?? this.playlists,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

/// Playlists Notifier
/// Manages playlist/course list state for My Courses section
class PlaylistsNotifier extends StateNotifier<PlaylistsState> {
  final Ref ref;

  PlaylistsNotifier(this.ref) : super(const PlaylistsState());

  Future<void> loadPlaylists() async {
    state = state.copyWith(isLoading: true, error: null);

    final repository = ref.read(videoRepositoryProvider);
    final result = await repository.getPlaylists();

    result.fold(
      (failure) => state = state.copyWith(isLoading: false, error: failure.message),
      (playlists) => state = state.copyWith(isLoading: false, playlists: playlists),
    );
  }
}

/// Playlists State Provider
final playlistsNotifierProvider =
    StateNotifierProvider<PlaylistsNotifier, PlaylistsState>((ref) {
  return PlaylistsNotifier(ref);
});
