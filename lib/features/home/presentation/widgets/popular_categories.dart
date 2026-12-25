import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/playlist_mapping.dart';
import '../../../../core/theme/app_theme.dart';

class PopularCategories extends StatelessWidget {
  const PopularCategories({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppTheme.spacingBase,
            AppTheme.spacingLg,
            AppTheme.spacingBase,
            AppTheme.spacingMd,
          ),
          child: Row(
            children: [
              Container(
                width: 3,
                height: 14,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [AppColors.primary, AppColors.primaryLight],
                  ),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: AppTheme.spacingSm),
              Text(
                AppStrings.popularCategories,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.1,
                      color: AppColors.textMuted,
                    ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 110,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            physics: const BouncingScrollPhysics(),
            padding:
                const EdgeInsets.symmetric(horizontal: AppTheme.spacingMd),
            itemCount: _categories.length,
            itemBuilder: (context, index) {
              final category = _categories[index];
              return _CategoryItem(
                icon: category['icon'] as IconData,
                label: category['label'] as String,
                color: category['color'] as Color,
                backgroundColor: category['bgColor'] as Color,
                playlistId: category['playlistId'] as String?,
              );
            },
          ),
        ),
      ],
    );
  }

  static final List<Map<String, dynamic>> _categories = [
    {
      'icon': Icons.phone_android_rounded,
      'label': AppStrings.phone,
      'color': AppColors.phoneBlue,
      'bgColor': AppColors.phoneBlueBg,
      'playlistId': PlaylistMapping.playlists['Phone Tricks'],
    },
    {
      'icon': Icons.computer_rounded,
      'label': AppStrings.computer,
      'color': AppColors.computerOrange,
      'bgColor': AppColors.computerOrangeBg,
      'playlistId': PlaylistMapping.playlists['Computer Tips & Tricks'],
    },
    {
      'icon': Icons.wifi_rounded,
      'label': AppStrings.internet,
      'color': AppColors.internetGreen,
      'bgColor': AppColors.internetGreenBg,
      'playlistId': PlaylistMapping.playlists['Internet Tips & Tricks'],
    },
    {
      'icon': Icons.photo_filter_rounded,
      'label': AppStrings.photoshop,
      'color': AppColors.photoshopPurple,
      'bgColor': AppColors.photoshopPurpleBg,
      'playlistId': PlaylistMapping.playlists['Adobe Photoshop CC'],
    },
    {
      'icon': Icons.smart_toy_rounded,
      'label': AppStrings.ai,
      'color': AppColors.aiRed,
      'bgColor': AppColors.aiRedBg,
      'playlistId': PlaylistMapping.playlists['AI Software Development'],
    },
  ];
}

class _CategoryItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;
  final Color backgroundColor;
  final String? playlistId;

  const _CategoryItem({
    required this.icon,
    required this.label,
    required this.color,
    required this.backgroundColor,
    this.playlistId,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingSm),
      child: GestureDetector(
        onTap: () {
          if (playlistId != null) {
            context.push(
              '/playlist/$playlistId/${Uri.encodeComponent(label)}',
            );
          }
        },
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 68,
              height: 68,
              decoration: AppTheme.glassDecoration(
                isDark: Theme.of(context).brightness == Brightness.dark,
              ).copyWith(
                borderRadius: BorderRadius.circular(AppTheme.radiusLg),
              ),
              child: Container(
                margin: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      color.withValues(alpha: 0.2),
                      color.withValues(alpha: 0.05),
                    ],
                  ),
                  borderRadius:
                      BorderRadius.circular(AppTheme.radiusMd - 1),
                ),
                child: Icon(
                  icon,
                  color: color,
                  size: 28,
                ),
              ),
            ),
            const SizedBox(height: AppTheme.spacingSm),
            SizedBox(
              width: 72,
              child: Text(
                label,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      fontSize: 11,
                      color: AppColors.textSecondary,
                      fontWeight: FontWeight.w500,
                    ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
