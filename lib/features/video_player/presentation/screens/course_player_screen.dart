import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/providers/download_provider.dart';
import '../../../../core/widgets/video_error_boundary.dart';
import '../widgets/custom_youtube_player.dart';
import '../widgets/local_video_player.dart';
import '../../../home/presentation/providers/video_providers.dart';

/// Course Player Screen
/// Shows YouTube player at top with playlist videos list below
class CoursePlayerScreen extends ConsumerStatefulWidget {
  final String playlistId;
  final String title;
  final String? thumbnailUrl;

  const CoursePlayerScreen({
    super.key,
    required this.playlistId,
    required this.title,
    this.thumbnailUrl,
  });

  @override
  ConsumerState<CoursePlayerScreen> createState() => _CoursePlayerScreenState();
}

class _CoursePlayerScreenState extends ConsumerState<CoursePlayerScreen>
    with WidgetsBindingObserver {
  bool _isFullScreen = false;
  bool _manualToggle = false;
  int _currentVideoIndex = 0;
  String? _currentVideoId;
  late GlobalKey _errorBoundaryKey;
  late GlobalKey<CustomYoutubePlayerState> _playerGlobalKey;

  @override
  void initState() {
    super.initState();
    _errorBoundaryKey = GlobalKey();
    _playerGlobalKey = GlobalKey();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      ref.read(playlistVideosNotifierProvider.notifier).reset();
      ref.read(playlistVideosNotifierProvider.notifier)
          .loadPlaylistVideos(widget.playlistId);
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeMetrics() {
    final view = WidgetsBinding.instance.platformDispatcher.views.first;
    final size = view.physicalSize;
    final isLandscape = size.width > size.height;

    if (isLandscape && !_isFullScreen && mounted && !_manualToggle) {
      _enterFullScreen();
    } else if (!isLandscape && _isFullScreen && mounted) {
      _exitFullScreen();
    }
  }

  void _toggleFullScreen() {
    _manualToggle = true;
    if (_isFullScreen) {
      _exitFullScreen();
      Future.microtask(() {
        if (mounted) _manualToggle = false;
      });
    } else {
      _enterFullScreen();
      Future.microtask(() {
        if (mounted) _manualToggle = false;
      });
    }
  }

  void _enterFullScreen() {
    if (_isFullScreen) return;
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.landscapeLeft,
      DeviceOrientation.landscapeRight,
    ]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);
    setState(() => _isFullScreen = true);
  }

  void _exitFullScreen() {
    if (!_isFullScreen) return;
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    setState(() => _isFullScreen = false);
  }

  void _playVideo(int index) {
    final playlistState = ref.read(playlistVideosNotifierProvider);
    if (index < playlistState.videos.length && index != _currentVideoIndex) {
      final video = playlistState.videos[index];
      setState(() {
        _currentVideoIndex = index;
        _currentVideoId = video.id;
      });
    }
  }

  void _retryPlayer() {
    setState(() {
      _errorBoundaryKey = GlobalKey();
      _playerGlobalKey = GlobalKey();
    });
  }

  @override
  Widget build(BuildContext context) {
    final playlistState = ref.watch(playlistVideosNotifierProvider);

    if (_currentVideoId == null && playlistState.videos.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted && _currentVideoId == null) {
          setState(() {
            _currentVideoIndex = 0;
            _currentVideoId = playlistState.videos[0].id;
          });
        }
      });
    }

    final currentVideo = playlistState.videos.isNotEmpty
        ? playlistState.videos[_currentVideoIndex.clamp(0, playlistState.videos.length - 1)]
        : null;

    if (_isFullScreen) {
      return _buildFullScreen(currentVideo);
    }
    return _buildNormalScreen(playlistState, currentVideo);
  }

  Widget _buildFullScreen(dynamic currentVideo) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop && mounted) {
          _exitFullScreen();
        }
      },
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Stack(
          children: [
            SizedBox.expand(
              child: VideoErrorBoundary(
                key: _errorBoundaryKey,
                onRetry: _retryPlayer,
                child: _currentVideoId != null
                    ? _buildFullScreenVideoPlayer(_currentVideoId!)
                    : Container(
                        color: Colors.black,
                        child: const Center(
                          child: CircularProgressIndicator(color: AppColors.primary),
                        ),
                      ),
              ),
            ),
            Positioned(
              top: MediaQuery.of(context).padding.top + 8,
              left: 16,
              child: GestureDetector(
                onTap: _toggleFullScreen,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.arrow_back_rounded,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
              ),
            ),
            Positioned(
              top: MediaQuery.of(context).padding.top + 8,
              right: 16,
              child: GestureDetector(
                onTap: _toggleFullScreen,
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.fullscreen_exit,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
              ),
            ),
          if (currentVideo != null)
            Positioned(
              top: MediaQuery.of(context).padding.top + 10,
              left: 56,
              right: 56,
              child: Text(
                currentVideo.title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
              ),
            ),
        ],
      ),
    ),
    );
  }

  Widget _buildNormalScreen(VideosState playlistState, dynamic currentVideo) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? AppColors.background : const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: isDark ? AppColors.surface : Colors.white,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: Icon(
            Icons.arrow_back_ios_rounded,
            color: isDark ? AppColors.textPrimary : const Color(0xFF1E293B),
          ),
        ),
        title: Text(
          widget.title,
          style: TextStyle(
            color: isDark ? AppColors.textPrimary : const Color(0xFF1E293B),
            fontWeight: FontWeight.w600,
            fontSize: 16,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: _toggleFullScreen,
            icon: Icon(
              _isFullScreen ? Icons.fullscreen_exit : Icons.fullscreen,
              color: isDark ? AppColors.textPrimary : const Color(0xFF1E293B),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          AspectRatio(
            aspectRatio: 16 / 9,
            child: VideoErrorBoundary(
              key: _errorBoundaryKey,
              onRetry: _retryPlayer,
              child: _currentVideoId != null
                  ? _buildVideoPlayer(_currentVideoId!)
                  : Container(
                      color: Colors.black,
                      child: const Center(
                        child: CircularProgressIndicator(color: AppColors.primary),
                      ),
                    ),
            ),
          ),

          // Current Video Info
          if (currentVideo != null)
            _buildCurrentVideoInfo(currentVideo, playlistState),

          // Playlist Videos List
          Expanded(
            child: _buildPlaylistVideos(playlistState),
          ),
        ],
      ),
    );
  }

  Widget _buildVideoPlayer(String videoId) {
    final localPath = ref.watch(
      downloadsNotifierProvider.select((s) {
        final videos = s.videos;
        for (final v in videos) {
          if (v['id'] == videoId && v['localPath'] != null) {
            return v['localPath'] as String;
          }
        }
        return null;
      }),
    );

    if (localPath != null) {
      return LocalVideoPlayer(
        localPath: localPath,
        autoPlay: true,
        onFullScreenTap: _toggleFullScreen,
      );
    }

    return CustomYoutubePlayer(
      key: _playerGlobalKey,
      videoId: videoId,
      autoPlay: true,
      onFullScreenTap: _toggleFullScreen,
    );
  }

  Widget _buildFullScreenVideoPlayer(String videoId) {
    final localPath = ref.watch(
      downloadsNotifierProvider.select((s) {
        final videos = s.videos;
        for (final v in videos) {
          if (v['id'] == videoId && v['localPath'] != null) {
            return v['localPath'] as String;
          }
        }
        return null;
      }),
    );

    if (localPath != null) {
      return LocalVideoPlayer(
        localPath: localPath,
        autoPlay: true,
        onFullScreenTap: _toggleFullScreen,
      );
    }

    return SizedBox.expand(
      child: FittedBox(
        fit: BoxFit.cover,
        child: SizedBox(
          width: MediaQuery.of(context).size.height * 16 / 9,
          height: MediaQuery.of(context).size.height,
          child: CustomYoutubePlayer(
            key: _playerGlobalKey,
            videoId: videoId,
            autoPlay: true,
            onFullScreenTap: _toggleFullScreen,
          ),
        ),
      ),
    );
  }

  Widget _buildCurrentVideoInfo(dynamic currentVideo, VideosState playlistState) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isDownloaded = ref.watch(
      downloadsNotifierProvider.select((s) => s.isDownloaded(currentVideo.id)),
    );
    final isDownloading = ref.watch(
      downloadsNotifierProvider.select((s) => s.isDownloading(currentVideo.id)),
    );
    final progress = ref.watch(
      downloadsNotifierProvider.select((s) => s.getProgress(currentVideo.id)),
    );

    return Container(
      padding: const EdgeInsets.all(12),
      color: isDark ? AppColors.surface : Colors.white,
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  currentVideo.title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: isDark ? AppColors.textPrimary : const Color(0xFF1E293B),
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  '${_currentVideoIndex + 1} / ${playlistState.videos.length} videos',
                  style: TextStyle(
                    fontSize: 12,
                    color: isDark ? AppColors.textSecondary : const Color(0xFF64748B),
                  ),
                ),
              ],
            ),
          ),
          GestureDetector(
            onTap: isDownloaded || isDownloading
                ? null
                : () async {
                    final video = {
                      'id': currentVideo.id,
                      'title': currentVideo.title,
                      'thumbnailUrl': currentVideo.thumbnailUrl,
                      'videoUrl': currentVideo.videoUrl,
                      'downloadedAt': DateTime.now().toIso8601String(),
                    };
                    final result = await ref.read(downloadsNotifierProvider.notifier).addDownload(video);
                    if (mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(result ? 'Downloaded!' : 'Download failed. Try again.'),
                          backgroundColor: result ? AppColors.success : AppColors.error,
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    }
                  },
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: isDownloaded
                    ? AppColors.success.withValues(alpha: 0.15)
                    : AppColors.primary.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(10),
              ),
              child: isDownloading
                  ? SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(
                        value: progress > 0 ? progress : null,
                        strokeWidth: 2,
                        color: AppColors.primary,
                      ),
                    )
                  : Icon(
                      isDownloaded ? Icons.download_done_rounded : Icons.download_rounded,
                      color: isDownloaded ? AppColors.success : AppColors.primary,
                      size: 20,
                    ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPlaylistVideos(VideosState state) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    if (state.isLoading) {
      return const Center(
        child: CircularProgressIndicator(color: AppColors.primary),
      );
    }

    if (state.error != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline_rounded,
              size: 48,
              color: AppColors.error,
            ),
            const SizedBox(height: 12),
            Text(
              state.error!,
              style: TextStyle(
                color: isDark ? AppColors.textPrimary : const Color(0xFF1E293B),
                fontSize: 14,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: () {
                ref.read(playlistVideosNotifierProvider.notifier)
                    .loadPlaylistVideos(widget.playlistId);
              },
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (state.videos.isEmpty) {
      return Center(
        child: Text(
          'No videos found',
          style: TextStyle(
            color: isDark ? AppColors.textSecondary : const Color(0xFF64748B),
            fontSize: 14,
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: state.videos.length,
      itemBuilder: (context, index) {
        final video = state.videos[index];
        final isPlaying = index == _currentVideoIndex;

        return _PlaylistVideoCard(
          video: video,
          index: index,
          isPlaying: isPlaying,
          onTap: () => _playVideo(index),
        );
      },
    );
  }
}

class _PlaylistVideoCard extends StatelessWidget {
  final dynamic video;
  final int index;
  final bool isPlaying;
  final VoidCallback onTap;

  const _PlaylistVideoCard({
    required this.video,
    required this.index,
    required this.isPlaying,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        color: isPlaying
            ? AppColors.primary.withValues(alpha: 0.1)
            : Colors.transparent,
        child: Row(
          children: [
            Container(
              width: 120,
              height: 68,
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1E293B) : const Color(0xFFE2E8F0),
                borderRadius: BorderRadius.circular(8),
              ),
              clipBehavior: Clip.antiAlias,
              child: Stack(
                children: [
                  if (video.thumbnailUrl.isNotEmpty)
                    CachedNetworkImage(
                      imageUrl: video.thumbnailUrl,
                      width: 120,
                      height: 68,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => const Center(
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                      errorWidget: (context, url, error) => Center(
                        child: Icon(Icons.play_arrow_rounded, color: isDark ? Colors.white54 : const Color(0xFF64748B), size: 24),
                      ),
                    )
                  else
                    Center(
                      child: Icon(Icons.play_arrow_rounded, color: isDark ? Colors.white54 : const Color(0xFF64748B), size: 24),
                    ),
                  if (isPlaying)
                    Container(
                      color: AppColors.primary.withValues(alpha: 0.7),
                      child: const Center(
                        child: Icon(Icons.play_arrow_rounded, color: Colors.white, size: 32),
                      ),
                    )
                  else
                    Center(
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: isDark ? Colors.black54 : Colors.black38,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.play_arrow_rounded, color: Colors.white, size: 20),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    video.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: isPlaying ? FontWeight.w600 : FontWeight.w500,
                      color: isPlaying
                          ? AppColors.primary
                          : (isDark ? AppColors.textPrimary : const Color(0xFF1E293B)),
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${index + 1}',
                    style: TextStyle(
                      fontSize: 11,
                      color: isDark ? AppColors.textSecondary : const Color(0xFF64748B),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}