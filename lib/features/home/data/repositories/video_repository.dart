import 'package:dartz/dartz.dart';
import '../../domain/entities/failure.dart';
import '../models/video_model.dart';
import '../../../../core/constants/playlist_mapping.dart';
import '../../../../core/services/youtube_api_service.dart';

export '../models/video_model.dart' show PlaylistModel;

/// Video Repository Interface
abstract class VideoRepositoryInterface {
  Future<Either<Failure, List<VideoModel>>> getVideos(String category);
  Future<Either<Failure, List<VideoModel>>> getPopularVideos();
  Future<Either<Failure, List<VideoModel>>> searchVideos(String query);
  Future<Either<Failure, List<VideoModel>>> getPlaylistVideos(String playlistId);
  Future<Either<Failure, List<PlaylistModel>>> getPlaylists();
}

/// Video Repository Implementation
/// Handles all video-related data operations with in-memory TTL caching
class VideoRepository implements VideoRepositoryInterface {
  final YouTubeApiService _api;

  VideoRepository(this._api);

  @override
  Future<Either<Failure, List<VideoModel>>> getVideos(String category) async {
    try {
      final playlistId = PlaylistMapping.getPlaylistId(category);
      if (playlistId == null) {
        return const Left(ServerFailure('No playlist found for this category'));
      }
      return await getPlaylistVideos(playlistId);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<VideoModel>>> getPopularVideos() async {
    try {
      final playlistIds = [
        PlaylistMapping.playlists['Phone Tricks']!,
        PlaylistMapping.playlists['Computer Tips & Tricks']!,
        PlaylistMapping.playlists['YouTube Course']!,
      ];

      final allVideos = <VideoModel>[];

      final futures = playlistIds.map((id) async {
        final result = await _api.fetchPlaylistVideos(id, maxResults: 5);
        return result.take(3).toList();
      });

      final results = await Future.wait(futures);
      for (final videos in results) {
        allVideos.addAll(videos);
      }

      return Right(allVideos);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<VideoModel>>> searchVideos(String query) async {
    try {
      final videos = await _api.fetchSearchResults(
        query,
        channelId: PlaylistMapping.channelId,
        maxResults: 20,
      );

      // Fetch durations in background (non-blocking)
      final videoIds = videos.map((v) => v.id).toList();
      _api.fetchDurations(videoIds).then((durations) {
        // Durations are cached for next call
      });

      return Right(videos);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<VideoModel>>> getPlaylistVideos(String playlistId) async {
    try {
      final videos = await _api.fetchPlaylistVideos(playlistId, maxResults: 50);

      // Fetch durations in background (non-blocking)
      final videoIds = videos.map((v) => v.id).toList();
      _api.fetchDurations(videoIds).then((durations) {
        // Durations are cached for next call
      });

      return Right(videos);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  @override
  Future<Either<Failure, List<PlaylistModel>>> getPlaylists() async {
    try {
      final playlists = await _api.fetchAllPlaylists();
      return Right(playlists);
    } catch (e) {
      return Left(ServerFailure(e.toString()));
    }
  }

  /// Format duration from seconds to readable string
  static String formatDuration(int totalSeconds) {
    if (totalSeconds <= 0) return '0:00';

    final hours = totalSeconds ~/ 3600;
    final minutes = (totalSeconds % 3600) ~/ 60;
    final seconds = totalSeconds % 60;

    if (hours > 0) {
      return '$hours:${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
    }
    return '$minutes:${seconds.toString().padLeft(2, '0')}';
  }
}
