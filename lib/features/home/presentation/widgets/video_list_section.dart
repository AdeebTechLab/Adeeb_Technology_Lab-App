import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/utils/app_extensions.dart';
import '../providers/video_providers.dart';
import 'video_card.dart';
import 'package:adeeb_technology_lab/core/widgets/shimmer_loading.dart';

/// Video List Section Widget
/// Displays list of videos with loading and error states
class VideoListSection extends ConsumerStatefulWidget {
  const VideoListSection({super.key});

  @override
  ConsumerState<VideoListSection> createState() => _VideoListSectionState();
}

class _VideoListSectionState extends ConsumerState<VideoListSection> {
  @override
  void initState() {
    super.initState();
    // Load videos on init - use a default playlist
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(videosNotifierProvider.notifier).loadVideos('Phone Tricks');
    });
  }

  @override
  Widget build(BuildContext context) {
    final videosState = ref.watch(videosNotifierProvider);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section Header
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(
            'ALL COURSES',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              color: AppColors.textSecondary,
              letterSpacing: 1.2,
            ),
          ),
        ),

        // Loading State
        if (videosState.isLoading) ...[
          const VideoCardShimmer(),
          const VideoCardShimmer(),
          const VideoCardShimmer(),
        ],

        // Error State
        if (videosState.error != null)
          Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  const Icon(
                    Icons.error_outline,
                    size: 48,
                    color: AppColors.error,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    videosState.error!,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      ref.read(videosNotifierProvider.notifier).loadVideos('Phone Tricks');
                    },
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
          ),

        // Videos List
        if (!videosState.isLoading && videosState.error == null) ...[
          SizedBox(
            height: videosState.videos.length > 5 ? 5 * 320.0 : null,
            child: ListView.builder(
              shrinkWrap: true,
              physics: videosState.videos.length > 5
                  ? const NeverScrollableScrollPhysics()
                  : null,
              itemCount: videosState.videos.length,
              itemBuilder: (context, index) {
                final video = videosState.videos[index];
                return VideoCard(
                  video: video,
                  onTap: () {
                    // Extract video ID and navigate to player
                    final videoId = video.videoUrl.youtubeVideoId ?? 'dQw4w9WgXcQ';
                    context.push('/video/$videoId');
                  },
                );
              },
            ),
          ),
        ],
      ],
    );
  }
}
