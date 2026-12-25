import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:path_provider/path_provider.dart';
import 'package:youtube_explode_dart/youtube_explode_dart.dart';

class DownloadService {
  static const String _boxName = 'downloads';
  static const String _key = 'downloaded_videos';
  final Dio _dio = Dio();
  final YoutubeExplode _yt = YoutubeExplode();

  Future<void> init() async {
    await Hive.openBox(_boxName);
  }

  Box get _box => Hive.box(_boxName);

  Future<Directory> get _downloadDir async {
    final dir = await getApplicationDocumentsDirectory();
    final downloadDir = Directory('${dir.path}/downloads');
    if (!await downloadDir.exists()) {
      await downloadDir.create(recursive: true);
    }
    return downloadDir;
  }

  List<Map<String, dynamic>> getDownloadedVideos() {
    final data = _box.get(_key);
    if (data == null) return [];
    final List<dynamic> list = jsonDecode(data as String);
    return list.cast<Map<String, dynamic>>();
  }

  bool _isYouTubeUrl(String url) {
    return url.contains('youtube.com/watch') ||
        url.contains('youtu.be/') ||
        url.contains('youtube.com/shorts/');
  }

  String? _extractVideoId(String url) {
    final uri = Uri.tryParse(url);
    if (uri == null) return null;

    if (url.contains('youtu.be/')) {
      return uri.pathSegments.isNotEmpty ? uri.pathSegments.first : null;
    }

    if (uri.queryParameters.containsKey('v')) {
      return uri.queryParameters['v'];
    }

    if (url.contains('youtube.com/shorts/')) {
      final parts = url.split('shorts/');
      if (parts.length > 1) {
        return parts.last.split('?').first;
      }
    }

    return null;
  }

  Future<String?> _getDirectVideoUrl(String videoUrl) async {
    try {
      final videoId = _extractVideoId(videoUrl);
      if (videoId == null) {
        debugPrint('DownloadService: Could not extract video ID from $videoUrl');
        return null;
      }

      debugPrint('DownloadService: Extracted video ID: $videoId');

      final manifest = await _yt.videos.streamsClient.getManifest(videoId);

      final maxResolution = const VideoResolution(1280, 720);

      final muxedStreams = manifest.muxed
          .where((s) => s.videoResolution <= maxResolution)
          .toList()
        ..sort((a, b) => b.videoResolution.compareTo(a.videoResolution));

      if (muxedStreams.isNotEmpty) {
        debugPrint('DownloadService: Found muxed stream: ${muxedStreams.first.videoResolution}');
        return muxedStreams.first.url.toString();
      }

      final videoStreams = manifest.videoOnly
          .where((s) => s.videoResolution <= maxResolution)
          .toList()
        ..sort((a, b) => b.videoResolution.compareTo(a.videoResolution));

      if (videoStreams.isNotEmpty) {
        debugPrint('DownloadService: Found video-only stream: ${videoStreams.first.videoResolution}');
        return videoStreams.first.url.toString();
      }

      debugPrint('DownloadService: No suitable stream found for video ID: $videoId');
      return null;
    } catch (e) {
      debugPrint('DownloadService: Error getting stream URL: $e');
      return null;
    }
  }

  Future<bool> addDownload(
    Map<String, dynamic> video, {
    void Function(double progress)? onProgress,
  }) async {
    final videos = getDownloadedVideos();
    if (videos.any((v) => v['id'] == video['id'])) {
      debugPrint('DownloadService: Video already downloaded: ${video['id']}');
      return false;
    }

    final videoUrl = video['videoUrl'] as String?;
    if (videoUrl == null || videoUrl.isEmpty) {
      debugPrint('DownloadService: No video URL provided for video: ${video['id']}');
      return false;
    }

    try {
      String? directUrl;

      if (_isYouTubeUrl(videoUrl)) {
        debugPrint('DownloadService: YouTube URL detected, extracting stream...');
        directUrl = await _getDirectVideoUrl(videoUrl);
      } else {
        directUrl = videoUrl;
      }

      if (directUrl == null || directUrl.isEmpty) {
        debugPrint('DownloadService: Could not get direct download URL');
        return false;
      }

      final dir = await _downloadDir;
      final fileName = '${video['id']}.mp4';
      final filePath = '${dir.path}/$fileName';
      final file = File(filePath);

      if (await file.exists()) {
        final existingSize = await file.length();
        if (existingSize > 0) {
          video['localPath'] = filePath;
          video['fileSize'] = existingSize;
          videos.insert(0, video);
          await _box.put(_key, jsonEncode(videos));
          debugPrint('DownloadService: File already exists, saved metadata');
          return true;
        }
      }

      debugPrint('DownloadService: Starting download from: $directUrl');
      await _dio.download(
        directUrl,
        filePath,
        onReceiveProgress: (received, total) {
          if (total > 0 && onProgress != null) {
            onProgress(received / total);
          }
        },
        options: Options(
          receiveTimeout: const Duration(minutes: 30),
          headers: {
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36',
          },
        ),
      );

      final fileSize = await file.length();
      if (fileSize == 0) {
        debugPrint('DownloadService: Downloaded file is empty');
        await file.delete();
        return false;
      }

      video['localPath'] = filePath;
      video['fileSize'] = fileSize;
      video['isOffline'] = true;
      videos.insert(0, video);
      await _box.put(_key, jsonEncode(videos));
      debugPrint('DownloadService: Download complete! File size: $fileSize bytes');
      return true;
    } catch (e) {
      debugPrint('DownloadService: Download failed: $e');
      final dir = await _downloadDir;
      final file = File('${dir.path}/${video['id']}.mp4');
      if (await file.exists()) {
        await file.delete();
      }
      return false;
    }
  }

  Future<bool> removeDownload(String videoId) async {
    final videos = getDownloadedVideos();
    final video = videos.firstWhere(
      (v) => v['id'] == videoId,
      orElse: () => {},
    );

    if (video.isNotEmpty && video['localPath'] != null) {
      final file = File(video['localPath'] as String);
      if (await file.exists()) {
        await file.delete();
      }
    }

    videos.removeWhere((v) => v['id'] == videoId);
    await _box.put(_key, jsonEncode(videos));
    return true;
  }

  bool isDownloaded(String videoId) {
    final videos = getDownloadedVideos();
    return videos.any((v) => v['id'] == videoId);
  }

  String? getLocalPath(String videoId) {
    final videos = getDownloadedVideos();
    final video = videos.firstWhere(
      (v) => v['id'] == videoId,
      orElse: () => {},
    );
    return video['localPath'] as String?;
  }

  Future<void> clearAll() async {
    final dir = await _downloadDir;
    if (await dir.exists()) {
      await dir.delete(recursive: true);
    }
    await _box.delete(_key);
  }

  void dispose() {
    _yt.close();
  }
}
