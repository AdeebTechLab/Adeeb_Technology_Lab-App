import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../home/data/repositories/video_repository.dart';
import '../../../home/presentation/providers/video_providers.dart';

/// Related Videos List Widget
/// Displays list of related videos from the same playlist
class RelatedVideosList extends ConsumerStatefulWidget {
  final String playlistId;
  final String currentVideoId;

  const RelatedVideosList({
    super.key,
    required this.playlistId,
    required this.currentVideoId,
  });

  @override
  ConsumerState<RelatedVideosList> createState() => _RelatedVideosListState();
}

class _RelatedVideosListState extends ConsumerState<RelatedVideosList> {
  @override
  void initState() {
    super.initState();
    ref.read(playlistVideosNotifierProvider.notifier).reset();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(playlistVideosNotifierProvider.notifier)
          .loadPlaylistVideos(widget.playlistId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final playlistState = ref.watch(playlistVideosNotifierProvider);

    if (playlistState.isLoading) {
      return const Padding(
        padding: EdgeInsets.all(16),
        child: Center(
          child: CircularProgressIndicator(color: AppColors.primary),
        ),
      );
    }

    if (playlistState.error != null) {
      return Padding(
        padding: const EdgeInsets.all(16),
        child: Center(
          child: Text(
            'Failed to load related videos',
            style: TextStyle(color: isDark ? AppColors.textSecondary : const Color(0xFF64748B)),
          ),
        ),
      );
    }

    // Filter out current video and get related videos
    final relatedVideos = playlistState.videos
        .where((v) => v.id != widget.currentVideoId)
        .toList();

    if (relatedVideos.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Related Videos',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: isDark ? AppColors.textPrimary : const Color(0xFF1E293B),
            ),
          ),
          const SizedBox(height: 16),

          // Related videos list
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: relatedVideos.length,
            itemBuilder: (context, index) {
              final video = relatedVideos[index];
              return _RelatedVideoCard(
                title: video.title,
                thumbnailUrl: video.thumbnailUrl,
                duration: VideoRepository.formatDuration(video.duration),
                videoId: video.id,
                onTap: () {
                  // Navigate to video player with new video
                  context.pushReplacement(
                    '/video/${video.id}',
                    extra: {
                      'title': video.title,
                      'description': video.description,
                      'playlistId': widget.playlistId,
                    },
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

class _RelatedVideoCard extends StatelessWidget {
  final String title;
  final String thumbnailUrl;
  final String duration;
  final String videoId;
  final VoidCallback onTap;

  const _RelatedVideoCard({
    required this.title,
    required this.thumbnailUrl,
    required this.duration,
    required this.videoId,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: isDark ? AppColors.surface : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isDark ? AppColors.borderLight : const Color(0xFFE5E7EB),
            ),
          ),
          child: Row(
            children: [
              // Thumbnail
              ClipRRect(
                borderRadius: const BorderRadius.horizontal(
                  left: Radius.circular(16),
                ),
                child: Stack(
                  children: [
                    CachedNetworkImage(
                      imageUrl: thumbnailUrl,
                      width: 120,
                      height: 80,
                      fit: BoxFit.cover,
                      placeholder: (context, url) => Container(
                        width: 120,
                        height: 80,
                        color: isDark ? AppColors.heroGradientEnd : const Color(0xFFE2E8F0),
                        child: const Center(
                          child: CircularProgressIndicator(
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                      errorWidget: (context, url, error) => Container(
                        width: 120,
                        height: 80,
                        color: isDark ? AppColors.heroGradientEnd : const Color(0xFFE2E8F0),
                        child: const Icon(
                          Icons.play_circle_outline,
                          color: AppColors.textOnPrimary,
                          size: 32,
                        ),
                      ),
                    ),
                    // Duration badge
                    Positioned(
                      bottom: 4,
                      right: 4,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.7),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          duration,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              // Title
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: isDark ? AppColors.textPrimary : const Color(0xFF1E293B),
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ),

              // More options
              IconButton(
                onPressed: () {},
                icon: Icon(
                  Icons.more_vert_rounded,
                  color: isDark ? AppColors.textHint : const Color(0xFF94A3B8),
                  size: 20,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
