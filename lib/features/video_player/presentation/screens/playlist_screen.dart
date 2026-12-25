import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../home/presentation/providers/video_providers.dart';
import '../../../home/presentation/widgets/video_card.dart';

/// Playlist Screen
/// Shows all videos from a YouTube playlist
class PlaylistScreen extends ConsumerStatefulWidget {
  final String playlistId;
  final String title;

  const PlaylistScreen({
    super.key,
    required this.playlistId,
    required this.title,
  });

  @override
  ConsumerState<PlaylistScreen> createState() => _PlaylistScreenState();
}

class _PlaylistScreenState extends ConsumerState<PlaylistScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      ref.read(playlistVideosNotifierProvider.notifier).reset();
      ref.read(playlistVideosNotifierProvider.notifier)
          .loadPlaylistVideos(widget.playlistId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final playlistState = ref.watch(playlistVideosNotifierProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.surface,
        elevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.of(context).pop(),
          icon: const Icon(
            Icons.arrow_back_ios_rounded,
            color: AppColors.textPrimary,
          ),
        ),
        title: Text(
          widget.title,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontWeight: FontWeight.w600,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
      ),
      body: _buildBody(playlistState),
    );
  }

  Widget _buildBody(VideosState state) {
    if (state.isLoading) {
      return const Center(
        child: CircularProgressIndicator(
          color: AppColors.primary,
        ),
      );
    }

    if (state.error != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.error_outline_rounded,
              size: 64,
              color: AppColors.error,
            ),
            const SizedBox(height: 16),
            Text(
              state.error!,
              style: const TextStyle(
                color: AppColors.textPrimary,
                fontSize: 16,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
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
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.video_library_outlined,
              size: 64,
              color: AppColors.textHint,
            ),
            SizedBox(height: 16),
            Text(
              'No videos found',
              style: TextStyle(
                color: AppColors.textSecondary,
                fontSize: 16,
              ),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: state.videos.length,
      itemBuilder: (context, index) {
        final video = state.videos[index];
        return VideoCard(
          video: video,
          onTap: () {
            // Navigate to video player with video data
            context.push('/video/${video.id}', extra: {
              'title': video.title,
              'description': video.description,
              'playlistId': widget.playlistId,
            });
          },
        );
      },
    );
  }
}
