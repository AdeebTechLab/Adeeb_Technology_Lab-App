import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../features/home/data/models/video_model.dart';
import '../constants/app_constants.dart';

/// Cache Service Provider
final cacheServiceProvider = Provider<CacheService>((ref) {
  throw UnimplementedError('CacheService must be overridden at startup');
});

/// Cache Service
/// Provides Hive-based caching for video data
class CacheService {
  static const String _videoBoxName = 'videos_cache';
  static const String _metadataBoxName = 'cache_metadata';

  late Box<Map> _videoBox;
  late Box<Map> _metadataBox;

  /// Initialize Hive and open boxes
  Future<void> init() async {
    await Hive.initFlutter();
    _videoBox = await Hive.openBox<Map>(_videoBoxName);
    _metadataBox = await Hive.openBox<Map>(_metadataBoxName);
  }

  /// Get cached videos for a playlist
  List<VideoModel>? getCachedVideos(String playlistId) {
    final metadata = _metadataBox.get(playlistId);
    if (metadata == null) return null;

    final cachedAt = DateTime.parse(metadata['cachedAt'] as String);
    if (DateTime.now().difference(cachedAt) > AppConstants.cacheExpiry) {
      _videoBox.delete(playlistId);
      _metadataBox.delete(playlistId);
      return null;
    }

    final cached = _videoBox.get(playlistId);
    if (cached == null) return null;

    final videosList = cached['videos'] as List;
    return videosList
        .map((v) => VideoModel.fromJson(Map<String, dynamic>.from(v as Map)))
        .toList();
  }

  /// Cache videos for a playlist
  Future<void> cacheVideos(String playlistId, List<VideoModel> videos) async {
    await _videoBox.put(playlistId, {
      'videos': videos.map((v) => v.toJson()).toList(),
    });
    await _metadataBox.put(playlistId, {
      'cachedAt': DateTime.now().toIso8601String(),
    });
  }

  /// Clear all cached data
  Future<void> clearAll() async {
    await _videoBox.clear();
    await _metadataBox.clear();
  }

  /// Clear cache for a specific playlist
  Future<void> clearPlaylist(String playlistId) async {
    await _videoBox.delete(playlistId);
    await _metadataBox.delete(playlistId);
  }
}
