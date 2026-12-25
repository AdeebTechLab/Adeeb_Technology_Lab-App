import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../features/home/data/models/video_model.dart';
import '../constants/app_constants.dart';
import '../constants/playlist_mapping.dart';

/// Cached API response with TTL
class _CachedResponse {
  final String data;
  final DateTime cachedAt;

  _CachedResponse(this.data) : cachedAt = DateTime.now();

  bool get isValid =>
      DateTime.now().difference(cachedAt) < AppConstants.cacheExpiry;
}

/// YouTube API Service with in-memory TTL caching
/// Reduces redundant API calls and speeds up repeated loads
class YouTubeApiService {
  final Dio _dio;
  static const String _apiKey = 'AIzaSyAI6cStEHShNcMz4LIGTbRV1g0ND_vrTxc';
  static const String _baseUrl = 'https://www.googleapis.com/youtube/v3';

  /// In-memory TTL cache: key -> CachedResponse
  final Map<String, _CachedResponse> _cache = {};

  YouTubeApiService(this._dio);

  String _cacheKey(String endpoint, Map<String, dynamic> params) {
    final sorted = Map.fromEntries(
      params.entries.toList()..sort((a, b) => a.key.compareTo(b.key)),
    );
    return '$endpoint:${jsonEncode(sorted)}';
  }

  Future<List<VideoModel>> fetchPlaylistVideos(
    String playlistId, {
    int maxResults = 20,
  }) async {
    final params = {
      'key': _apiKey,
      'playlistId': playlistId,
      'part': 'snippet,contentDetails,status',
      'maxResults': maxResults.toString(),
    };

    final key = _cacheKey('playlistItems', params);
    final cached = _cache[key];
    if (cached != null && cached.isValid) {
      return _parsePlaylistVideos(cached.data);
    }

    final response = await _dio.get(
      '$_baseUrl/playlistItems',
      queryParameters: params,
    );

    final raw = jsonEncode(response.data);
    _cache[key] = _CachedResponse(raw);

    return _parsePlaylistVideos(raw);
  }

  Future<List<VideoModel>> fetchSearchResults(
    String query, {
    String? channelId,
    int maxResults = 20,
  }) async {
    final params = <String, dynamic>{
      'key': _apiKey,
      'q': query,
      'part': 'snippet',
      'type': 'video',
      'maxResults': maxResults.toString(),
    };

    if (channelId != null && channelId.isNotEmpty) {
      params['channelId'] = channelId;
    }

    final key = _cacheKey('search', params);
    final cached = _cache[key];
    if (cached != null && cached.isValid) {
      return _parseSearchResults(cached.data);
    }

    final response = await _dio.get(
      '$_baseUrl/search',
      queryParameters: params,
    );

    final raw = jsonEncode(response.data);
    _cache[key] = _CachedResponse(raw);

    return _parseSearchResults(raw);
  }

  Future<Map<String, int>> fetchDurations(List<String> videoIds) async {
    if (videoIds.isEmpty) return {};

    final durations = <String, int>{};
    final batchSize = 50;

    for (var i = 0; i < videoIds.length; i += batchSize) {
      final batch = videoIds.sublist(
        i,
        (i + batchSize > videoIds.length) ? videoIds.length : i + batchSize,
      );

      final params = {
        'key': _apiKey,
        'id': batch.join(','),
        'part': 'contentDetails',
      };

      final key = _cacheKey('videos', params);
      final cached = _cache[key];

      Map<String, dynamic> data;
      if (cached != null && cached.isValid) {
        data = jsonDecode(cached.data) as Map<String, dynamic>;
      } else {
        final response = await _dio.get(
          '$_baseUrl/videos',
          queryParameters: params,
        );
        data = response.data as Map<String, dynamic>;
        _cache[key] = _CachedResponse(jsonEncode(data));
      }

      final items = data['items'] as List? ?? [];
      for (final item in items) {
        final id = item['id'] as String;
        final duration = item['contentDetails']?['duration'] as String? ?? 'PT0S';
        durations[id] = _parseDuration(duration);
      }
    }

    return durations;
  }

  List<VideoModel> _parsePlaylistVideos(String raw) {
    final data = jsonDecode(raw) as Map<String, dynamic>;
    final items = data['items'] as List? ?? [];

    return items.map((item) {
      final snippet = item['snippet'];
      final resourceId = snippet['resourceId'];
      final videoId = resourceId?['videoId'] as String? ?? '';

      return VideoModel(
        id: videoId,
        title: snippet['title'] ?? '',
        thumbnailUrl: snippet['thumbnails']?['high']?['url'] ??
            snippet['thumbnails']?['medium']?['url'] ??
            snippet['thumbnails']?['default']?['url'] ??
            '',
        videoUrl: 'https://www.youtube.com/watch?v=$videoId',
        category: '',
        description: snippet['description'] ?? '',
        createdAt: DateTime.tryParse(snippet['publishedAt'] ?? ''),
      );
    }).toList();
  }

  List<VideoModel> _parseSearchResults(String raw) {
    final data = jsonDecode(raw) as Map<String, dynamic>;
    final items = data['items'] as List? ?? [];

    return items.map((item) {
      final snippet = item['snippet'];
      final videoId = item['id']['videoId'] as String? ?? '';

      return VideoModel(
        id: videoId,
        title: snippet['title'] ?? '',
        thumbnailUrl: snippet['thumbnails']?['high']?['url'] ??
            snippet['thumbnails']?['medium']?['url'] ??
            '',
        videoUrl: 'https://www.youtube.com/watch?v=$videoId',
        category: 'search',
        description: snippet['description'] ?? '',
      );
    }).toList();
  }

  int _parseDuration(String isoDuration) {
    final regex = RegExp(r'PT(?:(\d+)H)?(?:(\d+)M)?(?:(\d+)S)?');
    final match = regex.firstMatch(isoDuration);
    if (match == null) return 0;

    final hours = int.tryParse(match.group(1) ?? '0') ?? 0;
    final minutes = int.tryParse(match.group(2) ?? '0') ?? 0;
    final seconds = int.tryParse(match.group(3) ?? '0') ?? 0;

    return (hours * 3600) + (minutes * 60) + seconds;
  }

  /// Clear all cached responses
  void clearCache() => _cache.clear();

  /// Clear expired entries
  void clearExpired() {
    _cache.removeWhere((_, v) => !v.isValid);
  }

  /// Fetch playlist details (title, thumbnail, video count)
  /// Uses YouTube Data API v3 playlists endpoint
  Future<List<PlaylistModel>> fetchPlaylists(List<String> playlistIds) async {
    if (playlistIds.isEmpty) return [];

    final allPlaylists = <PlaylistModel>[];
    final batchSize = 50;

    for (var i = 0; i < playlistIds.length; i += batchSize) {
      final batch = playlistIds.sublist(
        i,
        (i + batchSize > playlistIds.length) ? playlistIds.length : i + batchSize,
      );

      final params = {
        'key': _apiKey,
        'id': batch.join(','),
        'part': 'snippet,contentDetails',
        'maxResults': '50',
      };

      final key = _cacheKey('playlists', params);
      final cached = _cache[key];

      Map<String, dynamic> data;
      if (cached != null && cached.isValid) {
        data = jsonDecode(cached.data) as Map<String, dynamic>;
      } else {
        final response = await _dio.get(
          '$_baseUrl/playlists',
          queryParameters: params,
        );
        data = response.data as Map<String, dynamic>;
        _cache[key] = _cache[key] = _CachedResponse(jsonEncode(data));
      }

      final items = data['items'] as List? ?? [];
      for (final item in items) {
        allPlaylists.add(PlaylistModel.fromJson(item));
      }
    }

    return allPlaylists;
  }

  /// Fetch all playlists from PlaylistMapping
  Future<List<PlaylistModel>> fetchAllPlaylists() async {
    final playlistIds = PlaylistMapping.playlists.values.toList();
    return fetchPlaylists(playlistIds);
  }
}

/// YouTube API Service Provider
final youtubeApiServiceProvider = Provider<YouTubeApiService>((ref) {
  final dio = ref.watch(
    Provider<Dio>((_) => Dio()),
  );
  return YouTubeApiService(dio);
});
