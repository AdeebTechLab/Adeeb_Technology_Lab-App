import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_strings.dart';
import '../../../../core/constants/playlist_mapping.dart';
import '../../../../core/theme/app_theme.dart';

/// All Courses Grid — Glassmorphic cards with gradient accents
class AllCoursesGrid extends StatefulWidget {
  const AllCoursesGrid({super.key});

  @override
  State<AllCoursesGrid> createState() => _AllCoursesGridState();
}

class _AllCoursesGridState extends State<AllCoursesGrid> {
  bool _isExpanded = false;
  static const int _initialItemCount = 8;

  @override
  Widget build(BuildContext context) {
    final displayCount = _isExpanded ? _courses.length : _initialItemCount;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section header with accent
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
                    colors: [AppColors.cyan, AppColors.emerald],
                  ),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(width: AppTheme.spacingSm),
              Text(
                AppStrings.allCourses,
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

        // Grid of courses
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppTheme.spacingBase),
          child: AnimatedSize(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOutCubic,
            child: SizedBox(
              height: _isExpanded ? null : 200,
              child: GridView.builder(
                shrinkWrap: true,
                physics: _isExpanded
                    ? const NeverScrollableScrollPhysics()
                    : const NeverScrollableScrollPhysics(),
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 4,
                  childAspectRatio: 0.82,
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 12,
                ),
                itemCount: displayCount,
                itemBuilder: (context, index) {
                  final course = _courses[index];
                  return _CourseItem(
                    icon: course['icon'] as IconData,
                    label: course['label'] as String,
                    color: course['color'] as Color,
                    backgroundColor: course['bgColor'] as Color,
                    playlistId: course['playlistId'] as String?,
                  );
                },
              ),
            ),
          ),
        ),

        // See More / See Less button
        if (_courses.length > _initialItemCount)
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppTheme.spacingBase,
              vertical: AppTheme.spacingMd,
            ),
            child: Center(
              child: GestureDetector(
                onTap: () => setState(() => _isExpanded = !_isExpanded),
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppTheme.spacingLg,
                    vertical: AppTheme.spacingSm + 2,
                  ),
                  decoration: AppTheme.glassDecoration(
                    isDark: Theme.of(context).brightness == Brightness.dark,
                  ).copyWith(
                    borderRadius: BorderRadius.circular(AppTheme.radiusFull),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _isExpanded ? 'Show Less' : 'Show All Courses',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: AppColors.primary,
                          letterSpacing: 0.02,
                        ),
                      ),
                      const SizedBox(width: AppTheme.spacingXs),
                      AnimatedRotation(
                        turns: _isExpanded ? 0.5 : 0,
                        duration: const Duration(milliseconds: 250),
                        child: const Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: AppColors.primary,
                          size: 18,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

        const SizedBox(height: AppTheme.spacingSm),
      ],
    );
  }

  static final List<Map<String, dynamic>> _courses = [
    {
      'icon': Icons.palette_rounded,
      'label': AppStrings.corelDraw,
      'color': AppColors.corelDrawBrown,
      'bgColor': AppColors.corelDrawBrownBg,
      'playlistId': PlaylistMapping.playlists['CorelDraw'],
    },
    {
      'icon': Icons.phone_android_rounded,
      'label': AppStrings.phoneTricks,
      'color': AppColors.phoneBlue,
      'bgColor': AppColors.phoneBlueBg,
      'playlistId': PlaylistMapping.playlists['Phone Tricks'],
    },
    {
      'icon': Icons.wifi_rounded,
      'label': AppStrings.internetTips,
      'color': AppColors.internetGreen,
      'bgColor': AppColors.internetGreenBg,
      'playlistId': PlaylistMapping.playlists['Internet Tips & Tricks'],
    },
    {
      'icon': Icons.chat_rounded,
      'label': AppStrings.whatsappTips,
      'color': AppColors.lightGreen,
      'bgColor': AppColors.lightGreenBg,
      'playlistId': PlaylistMapping.playlists['WhatsApp Tips & Tricks'],
    },
    {
      'icon': Icons.photo_filter_rounded,
      'label': AppStrings.adobePhotoshop,
      'color': AppColors.photoshopPurple,
      'bgColor': AppColors.photoshopPurpleBg,
      'playlistId': PlaylistMapping.playlists['Adobe Photoshop CC'],
    },
    {
      'icon': Icons.architecture_rounded,
      'label': AppStrings.autocad,
      'color': AppColors.cyanCat,
      'bgColor': AppColors.cyanCatBg,
      'playlistId': PlaylistMapping.playlists['AutoCAD Course'],
    },
    {
      'icon': Icons.facebook_rounded,
      'label': AppStrings.facebookTips,
      'color': AppColors.indigo,
      'bgColor': AppColors.indigoBg,
      'playlistId': PlaylistMapping.playlists['Facebook Tips & Tricks'],
    },
    {
      'icon': Icons.computer_rounded,
      'label': AppStrings.computerTips,
      'color': AppColors.computerOrange,
      'bgColor': AppColors.computerOrangeBg,
      'playlistId': PlaylistMapping.playlists['Computer Tips & Tricks'],
    },
    {
      'icon': Icons.sim_card_rounded,
      'label': AppStrings.simCardTricks,
      'color': AppColors.teal,
      'bgColor': AppColors.tealBg,
      'playlistId': PlaylistMapping.playlists['SIM Card Tricks & Tips'],
    },
    {
      'icon': Icons.sports_esports_rounded,
      'label': AppStrings.gamingTips,
      'color': AppColors.deepOrange,
      'bgColor': AppColors.deepOrangeBg,
      'playlistId': PlaylistMapping.playlists['Gaming Tips & Tricks'],
    },
    {
      'icon': Icons.attach_money_rounded,
      'label': AppStrings.onlineEarning,
      'color': AppColors.amberCat,
      'bgColor': AppColors.amberCatBg,
      'playlistId': PlaylistMapping.playlists['Online Earning Tips'],
    },
    {
      'icon': Icons.build_rounded,
      'label': AppStrings.makeGadgets,
      'color': AppColors.blueGrey,
      'bgColor': AppColors.blueGreyBg,
      'playlistId': PlaylistMapping.playlists['Make Gadgets at Home'],
    },
    {
      'icon': Icons.play_circle_rounded,
      'label': AppStrings.youtubeCourse,
      'color': AppColors.aiRed,
      'bgColor': AppColors.aiRedBg,
      'playlistId': PlaylistMapping.playlists['YouTube Course'],
    },
    {
      'icon': Icons.email_rounded,
      'label': AppStrings.gmailTips,
      'color': AppColors.coral,
      'bgColor': AppColors.coralBg,
      'playlistId': PlaylistMapping.playlists['Gmail Tips & Tricks'],
    },
    {
      'icon': Icons.unfold_more_rounded,
      'label': AppStrings.unboxingReviews,
      'color': AppColors.gold,
      'bgColor': AppColors.goldBg,
      'playlistId': PlaylistMapping.playlists['Unboxing & Reviews'],
    },
    {
      'icon': Icons.terminal_rounded,
      'label': AppStrings.kaliLinux,
      'color': AppColors.darkBlue,
      'bgColor': AppColors.darkBlueBg,
      'playlistId': PlaylistMapping.playlists['Kali Linux Course'],
    },
    {
      'icon': Icons.text_snippet_rounded,
      'label': AppStrings.inpage,
      'color': AppColors.maroon,
      'bgColor': AppColors.maroonBg,
      'playlistId': PlaylistMapping.playlists['InPage Course'],
    },
    {
      'icon': Icons.school_rounded,
      'label': AppStrings.adeebIntro,
      'color': AppColors.primary,
      'bgColor': AppColors.accentGlow,
      'playlistId': PlaylistMapping.playlists['Adeeb Tech Lab Intro'],
    },
    {
      'icon': Icons.memory_rounded,
      'label': AppStrings.arduinoUno,
      'color': AppColors.navy,
      'bgColor': AppColors.navyBg,
      'playlistId': PlaylistMapping.playlists['Arduino Uno Course'],
    },
    {
      'icon': Icons.language_rounded,
      'label': AppStrings.websiteDev,
      'color': AppColors.emeraldCat,
      'bgColor': AppColors.emeraldCatBg,
      'playlistId': PlaylistMapping.playlists['Website Development'],
    },
    {
      'icon': Icons.videocam_rounded,
      'label': AppStrings.premierePro,
      'color': AppColors.purple,
      'bgColor': AppColors.purpleBg,
      'playlistId': PlaylistMapping.playlists['Adobe Premiere Pro CC'],
    },
    {
      'icon': Icons.animation_rounded,
      'label': AppStrings.afterEffects,
      'color': AppColors.sapphire,
      'bgColor': AppColors.sapphireBg,
      'playlistId': PlaylistMapping.playlists['Adobe After Effects'],
    },
    {
      'icon': Icons.phone_iphone_rounded,
      'label': AppStrings.appDevelopment,
      'color': AppColors.aiRed,
      'bgColor': AppColors.aiRedBg,
      'playlistId': PlaylistMapping.playlists['App Development'],
    },
    {
      'icon': Icons.table_chart_rounded,
      'label': AppStrings.msExcel,
      'color': AppColors.emerald,
      'bgColor': const Color(0x1A22C55E),
      'playlistId': PlaylistMapping.playlists['MS Excel Course'],
    },
    {
      'icon': Icons.book_rounded,
      'label': AppStrings.msPublisher,
      'color': AppColors.ruby,
      'bgColor': AppColors.rubyBg,
      'playlistId': PlaylistMapping.playlists['MS Publisher Course'],
    },
    {
      'icon': Icons.brush_rounded,
      'label': AppStrings.adobeIllustrator,
      'color': AppColors.orange,
      'bgColor': AppColors.orangeBg,
      'playlistId': PlaylistMapping.playlists['Adobe Illustrator CC'],
    },
    {
      'icon': Icons.article_rounded,
      'label': AppStrings.msWord,
      'color': AppColors.sapphire,
      'bgColor': AppColors.sapphireBg,
      'playlistId': PlaylistMapping.playlists['MS Word Course'],
    },
    {
      'icon': Icons.slideshow_rounded,
      'label': AppStrings.msPowerPoint,
      'color': AppColors.deepOrange,
      'bgColor': AppColors.deepOrangeBg,
      'playlistId': PlaylistMapping.playlists['MS PowerPoint Course'],
    },
    {
      'icon': Icons.smart_toy_rounded,
      'label': AppStrings.aiSoftware,
      'color': AppColors.aiRed,
      'bgColor': AppColors.aiRedBg,
      'playlistId': PlaylistMapping.playlists['AI Software Development'],
    },
    {
      'icon': Icons.android_rounded,
      'label': AppStrings.androidStudio,
      'color': AppColors.emerald,
      'bgColor': const Color(0x1A22C55E),
      'playlistId': PlaylistMapping.playlists['Android Studio'],
    },
    {
      'icon': Icons.account_balance_rounded,
      'label': AppStrings.onlineBanking,
      'color': AppColors.navy,
      'bgColor': AppColors.navyBg,
      'playlistId': PlaylistMapping.playlists['Online Banking'],
    },
    {
      'icon': Icons.extension_rounded,
      'label': AppStrings.extensionDev,
      'color': AppColors.amberCat,
      'bgColor': AppColors.amberCatBg,
      'playlistId': PlaylistMapping.playlists['Extension Development'],
    },
    {
      'icon': Icons.laptop_mac_rounded,
      'label': AppStrings.chromeOs,
      'color': AppColors.cyanCat,
      'bgColor': AppColors.cyanCatBg,
      'playlistId': PlaylistMapping.playlists['ChromeOS'],
    },
    {
      'icon': Icons.folder_rounded,
      'label': AppStrings.project,
      'color': AppColors.blueGrey,
      'bgColor': AppColors.blueGreyBg,
      'playlistId': PlaylistMapping.playlists['Project'],
    },
    {
      'icon': Icons.security_rounded,
      'label': AppStrings.security,
      'color': AppColors.aiRed,
      'bgColor': AppColors.aiRedBg,
      'playlistId': PlaylistMapping.playlists['Security'],
    },
    {
      'icon': Icons.design_services_rounded,
      'label': AppStrings.canva,
      'color': AppColors.sapphire,
      'bgColor': AppColors.sapphireBg,
      'playlistId': PlaylistMapping.playlists['Canva'],
    },
    {
      'icon': Icons.account_balance_rounded,
      'label': AppStrings.iub,
      'color': AppColors.navy,
      'bgColor': AppColors.navyBg,
      'playlistId': PlaylistMapping.playlists['Islamia University Bahawalpur'],
    },
  ];
}

class _CourseItem extends StatefulWidget {
  final IconData icon;
  final String label;
  final Color color;
  final Color backgroundColor;
  final String? playlistId;

  const _CourseItem({
    required this.icon,
    required this.label,
    required this.color,
    required this.backgroundColor,
    this.playlistId,
  });

  @override
  State<_CourseItem> createState() => _CourseItemState();
}

class _CourseItemState extends State<_CourseItem> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if (widget.playlistId != null) {
          context.push(
            '/playlist/${widget.playlistId}/${Uri.encodeComponent(widget.label)}',
          );
        }
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 58,
            height: 58,
            decoration: AppTheme.glassDecoration(
              isDark: Theme.of(context).brightness == Brightness.dark,
            ).copyWith(
              borderRadius: BorderRadius.circular(AppTheme.radiusMd),
            ),
            child: Container(
              margin: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    widget.color.withValues(alpha: 0.25),
                    widget.color.withValues(alpha: 0.05),
                  ],
                ),
                borderRadius: BorderRadius.circular(AppTheme.radiusSm - 1),
              ),
              child: Icon(
                widget.icon,
                color: widget.color,
                size: 24,
              ),
            ),
          ),
          const SizedBox(height: AppTheme.spacingXs),
          SizedBox(
            width: 64,
            child: Text(
              widget.label,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    fontSize: 9,
                    color: AppColors.textMuted,
                    fontWeight: FontWeight.w500,
                    height: 1.2,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}
