import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/providers/download_provider.dart';
import '../../../../core/widgets/video_error_boundary.dart';
import '../widgets/custom_youtube_player.dart';
import '../widgets/local_video_player.dart';
import '../widgets/related_videos_list.dart';

class VideoPlayerScreen extends ConsumerStatefulWidget {
  final String videoId;
  final String? title;
  final String? description;
  final String? playlistId;
  final String? videoUrl;
  final String? localPath;

  const VideoPlayerScreen({
    super.key,
    required this.videoId,
    this.title,
    this.description,
    this.playlistId,
    this.videoUrl,
    this.localPath,
  });

  @override
  ConsumerState<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends ConsumerState<VideoPlayerScreen>
    with WidgetsBindingObserver {
  late GlobalKey _errorBoundaryKey;
  late GlobalKey<CustomYoutubePlayerState> _playerGlobalKey;
  bool _isFullScreen = false;
  bool _manualToggle = false;

  @override
  void initState() {
    super.initState();
    _errorBoundaryKey = GlobalKey();
    _playerGlobalKey = GlobalKey();
    WidgetsBinding.instance.addObserver(this);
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

  void _retryPlayer() {
    setState(() {
      _errorBoundaryKey = GlobalKey();
      _playerGlobalKey = GlobalKey();
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDownloaded = ref.watch(
      downloadsNotifierProvider.select((s) => s.isDownloaded(widget.videoId)),
    );
    final localPath = widget.localPath ??
        (isDownloaded
            ? ref.read(downloadsNotifierProvider.notifier).getLocalPath(widget.videoId)
            : null);

    if (_isFullScreen) {
      return _buildFullScreen(localPath);
    }
    return _buildNormalScreen(localPath);
  }

  Widget _buildFullScreen(String? localPath) {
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
            Center(
              child: AspectRatio(
                aspectRatio: 16 / 9,
                child: VideoErrorBoundary(
                  key: _errorBoundaryKey,
                  onRetry: _retryPlayer,
                  child: localPath != null
                      ? LocalVideoPlayer(
                          localPath: localPath,
                          autoPlay: true,
                          onFullScreenTap: _toggleFullScreen,
                        )
                      : CustomYoutubePlayer(
                          key: _playerGlobalKey,
                          videoId: widget.videoId,
                          autoPlay: true,
                          onFullScreenTap: _toggleFullScreen,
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
          if (widget.title != null)
            Positioned(
              top: MediaQuery.of(context).padding.top + 10,
              left: 56,
              right: 56,
              child: Text(
                widget.title!,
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

  Widget _buildNormalScreen(String? localPath) {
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
          widget.title ?? 'Watch in App',
          style: TextStyle(
            color: isDark ? AppColors.textPrimary : const Color(0xFF1E293B),
            fontWeight: FontWeight.w600,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          VideoErrorBoundary(
            key: _errorBoundaryKey,
            onRetry: _retryPlayer,
            child: localPath != null
                ? LocalVideoPlayer(
                    localPath: localPath,
                    autoPlay: true,
                    onFullScreenTap: _toggleFullScreen,
                  )
                : CustomYoutubePlayer(
                    key: _playerGlobalKey,
                    videoId: widget.videoId,
                    autoPlay: true,
                    onFullScreenTap: _toggleFullScreen,
                  ),
          ),
          Expanded(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  _buildVideoInfo(),
                  const SizedBox(height: 16),
                  if (widget.playlistId != null)
                    RelatedVideosList(
                      playlistId: widget.playlistId!,
                      currentVideoId: widget.videoId,
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildVideoInfo() {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.title ?? 'Video Title',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.w700,
            color: isDark ? AppColors.textPrimary : const Color(0xFF1E293B),
            height: 1.3,
          ),
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            _ActionButton(
              icon: Icons.thumb_up_outlined,
              label: 'Like',
              onTap: () {},
            ),
            const SizedBox(width: 16),
            _ActionButton(
              icon: Icons.share_outlined,
              label: 'Share',
              onTap: () {},
            ),
            const SizedBox(width: 16),
            _DownloadButton(
              videoId: widget.videoId,
              title: widget.title ?? 'Video',
              videoUrl: widget.videoUrl,
              thumbnailUrl: 'https://img.youtube.com/vi/${widget.videoId}/mqdefault.jpg',
            ),
            const SizedBox(width: 16),
            _ActionButton(
              icon: Icons.bookmark_border_rounded,
              label: 'Save',
              onTap: () {},
            ),
          ],
        ),
        const SizedBox(height: 16),
        if (widget.description != null && widget.description!.isNotEmpty)
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: isDark ? AppColors.surface : Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isDark ? Colors.white.withValues(alpha: 0.06) : const Color(0xFFE5E7EB),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Description',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: isDark ? AppColors.textPrimary : const Color(0xFF1E293B),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  widget.description!,
                  style: TextStyle(
                    fontSize: 14,
                    color: isDark ? AppColors.textSecondary : const Color(0xFF64748B),
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: isDark ? AppColors.surface : Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isDark ? Colors.white.withValues(alpha: 0.06) : const Color(0xFFE5E7EB),
              ),
            ),
            child: Icon(icon, color: AppColors.primary, size: 24),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: isDark ? AppColors.textSecondary : const Color(0xFF64748B),
            ),
          ),
        ],
      ),
    );
  }
}

class _DownloadButton extends ConsumerWidget {
  final String videoId;
  final String title;
  final String? videoUrl;
  final String thumbnailUrl;

  const _DownloadButton({
    required this.videoId,
    required this.title,
    this.videoUrl,
    required this.thumbnailUrl,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final isDownloaded = ref.watch(
      downloadsNotifierProvider.select((s) => s.isDownloaded(videoId)),
    );
    final isDownloading = ref.watch(
      downloadsNotifierProvider.select((s) => s.isDownloading(videoId)),
    );
    final progress = ref.watch(
      downloadsNotifierProvider.select((s) => s.getProgress(videoId)),
    );

    return GestureDetector(
      onTap: isDownloaded || isDownloading
          ? null
          : () async {
              if (videoUrl == null || videoUrl!.isEmpty) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Video URL not available for download'),
                    backgroundColor: AppColors.warning,
                  ),
                );
                return;
              }
              final video = {
                'id': videoId,
                'title': title,
                'thumbnailUrl': thumbnailUrl,
                'videoUrl': videoUrl,
                'downloadedAt': DateTime.now().toIso8601String(),
              };
              final result = await ref.read(downloadsNotifierProvider.notifier).addDownload(video);
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(result ? 'Downloaded!' : 'Download failed. Try again.'),
                    backgroundColor: result ? AppColors.success : AppColors.error,
                  ),
                );
              }
            },
      child: Column(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: isDark ? AppColors.surface : Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isDark ? Colors.white.withValues(alpha: 0.06) : const Color(0xFFE5E7EB),
              ),
            ),
            child: isDownloading
                ? Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        width: 36,
                        height: 36,
                        child: CircularProgressIndicator(
                          value: progress > 0 ? progress : null,
                          strokeWidth: 3,
                          color: AppColors.primary,
                          backgroundColor: AppColors.primary.withValues(alpha: 0.2),
                        ),
                      ),
                      if (progress > 0)
                        Text(
                          '${(progress * 100).toInt()}%',
                          style: const TextStyle(fontSize: 9, fontWeight: FontWeight.w700, color: AppColors.primary),
                        ),
                    ],
                  )
                : Icon(
                    isDownloaded ? Icons.download_done_rounded : Icons.download_outlined,
                    color: isDownloaded ? AppColors.success : AppColors.primary,
                    size: 24,
                  ),
          ),
          const SizedBox(height: 4),
          Text(
            isDownloaded ? 'Saved' : isDownloading ? 'Downloading...' : 'Download',
            style: TextStyle(
              fontSize: 12,
              color: isDark ? AppColors.textSecondary : const Color(0xFF64748B),
            ),
          ),
        ],
      ),
    );
  }
}
