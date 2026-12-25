import 'dart:async';
import 'package:flutter/material.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';
import '../../../../core/constants/app_colors.dart';

/// Custom YouTube Player - fullscreen handled externally
class CustomYoutubePlayer extends StatefulWidget {
  final String videoId;
  final bool autoPlay;
  final double aspectRatio;
  final VoidCallback? onFullScreenTap;
  final bool expandToFill;

  const CustomYoutubePlayer({
    super.key,
    required this.videoId,
    this.autoPlay = true,
    this.aspectRatio = 16 / 9,
    this.onFullScreenTap,
    this.expandToFill = false,
  });

  @override
  State<CustomYoutubePlayer> createState() => CustomYoutubePlayerState();
}

class CustomYoutubePlayerState extends State<CustomYoutubePlayer> {
  late YoutubePlayerController controller;
  bool _isLoading = true;
  bool _hasError = false;
  String _errorMsg = '';
  StreamSubscription<YoutubePlayerValue>? _sub;
  Timer? _timeoutTimer;

  YoutubePlayerController get ytController => controller;

  @override
  void initState() {
    super.initState();
    controller = YoutubePlayerController(
      params: const YoutubePlayerParams(
        showControls: true,
        showFullscreenButton: false,
        mute: false,
        playsInline: true,
        enableCaption: false,
        interfaceLanguage: 'en',
      ),
    );
    _sub = controller.stream.listen(
      _onPlayerValueChanged,
      onError: (error) {
        if (!mounted) return;
        _timeoutTimer?.cancel();
        setState(() {
          _hasError = true;
          _isLoading = false;
          _errorMsg = 'Stream error: $error';
        });
      },
    );
    _loadVideo(widget.videoId, initial: true);
  }

  @override
  void didUpdateWidget(covariant CustomYoutubePlayer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.videoId != widget.videoId) {
      _loadVideo(widget.videoId);
    }
  }

  void _onPlayerValueChanged(YoutubePlayerValue value) {
    if (!mounted) return;
    if (value.playerState == PlayerState.cued && _isLoading) {
      _timeoutTimer?.cancel();
      setState(() => _isLoading = false);
      if (widget.autoPlay) controller.playVideo();
    }
    if (value.playerState == PlayerState.playing && _isLoading) {
      _timeoutTimer?.cancel();
      setState(() => _isLoading = false);
    }
    if (value.playerState == PlayerState.buffering && _isLoading) {
      _timeoutTimer?.cancel();
      _timeoutTimer = Timer(const Duration(seconds: 30), () {
        if (mounted && _isLoading) {
          setState(() {
            _hasError = true;
            _isLoading = false;
            _errorMsg = 'Video took too long to load.';
          });
        }
      });
    }
  }

  void _loadVideo(String videoId, {bool initial = false}) {
    _timeoutTimer?.cancel();
    setState(() {
      _isLoading = true;
      _hasError = false;
      _errorMsg = '';
    });

    final delay = initial ? const Duration(milliseconds: 800) : Duration.zero;
    Future.delayed(delay, () {
      if (!mounted) return;
      controller.loadVideoById(videoId: videoId);
      _timeoutTimer = Timer(const Duration(seconds: 30), () {
        if (mounted && _isLoading) {
          setState(() {
            _hasError = true;
            _isLoading = false;
            _errorMsg = 'Video took too long to load.';
          });
        }
      });
    });
  }

  void _retry() {
    setState(() {
      _hasError = false;
      _isLoading = true;
      _errorMsg = '';
    });
    _loadVideo(widget.videoId);
  }

  void _disposePlayer() {
    _timeoutTimer?.cancel();
    _sub?.cancel();
    controller.close();
  }

  @override
  void dispose() {
    _disposePlayer();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_hasError) {
      return _buildErrorWidget();
    }

    final player = Stack(
      alignment: Alignment.center,
      children: [
        YoutubePlayer(
          controller: controller,
          aspectRatio: widget.aspectRatio,
        ),
        if (_isLoading)
          Container(
            color: Colors.black,
            child: const Center(
              child: CircularProgressIndicator(
                color: AppColors.primary,
                strokeWidth: 3,
              ),
            ),
          ),
      ],
    );

    if (widget.expandToFill) {
      return SizedBox.expand(child: player);
    }

    return AspectRatio(
      aspectRatio: widget.aspectRatio,
      child: player,
    );
  }

  Widget _buildErrorWidget() {
    return AspectRatio(
      aspectRatio: widget.aspectRatio,
      child: Container(
        color: Colors.black,
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(
                  Icons.error_outline_rounded,
                  size: 48,
                  color: AppColors.error,
                ),
                const SizedBox(height: 12),
                const Text(
                  'Failed to load video',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (_errorMsg.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    _errorMsg,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.6),
                      fontSize: 12,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: _retry,
                  icon: const Icon(Icons.refresh_rounded, size: 20),
                  label: const Text('Retry'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 12,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
