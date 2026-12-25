import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class PortalsScreen extends ConsumerStatefulWidget {
  const PortalsScreen({super.key});

  @override
  ConsumerState<PortalsScreen> createState() => _PortalsScreenState();
}

class _PortalsScreenState extends ConsumerState<PortalsScreen> {
  static const _portals = [
    {
      'title': 'Adeeb Technology Lab Official',
      'url': 'https://adeeb-technology-lab-website.vercel.app/',
      'image': 'assets/portal_icons/Adeeb technology Lab Official.png',
      'color': Color(0xFFFF6B00),
    },
    {
      'title': 'Salman Adeeb Portfolio',
      'url': 'https://portfolio-website-single-page-3-d.vercel.app/',
      'image': 'assets/portal_icons/Salman Adeeb Portfolio.jpg',
      'color': Color(0xFF6366F1),
    },
    {
      'title': 'Adeeb Tech Lab Tech Store',
      'url': 'https://adeeb-technology-lab.blogspot.com/',
      'image': 'assets/portal_icons/The Computer Courses.png',
      'color': Color(0xFF10B981),
    },
    {
      'title': 'The Computer Courses',
      'url': 'https://the-computer-courses-web.vercel.app/',
      'image': 'assets/portal_icons/The Computer Courses.png',
      'color': Color(0xFF3B82F6),
    },
    {
      'title': 'LMS Adeeb Tech Lab',
      'url': 'https://lms-adeeb-technology-lab.vercel.app/',
      'image': 'assets/portal_icons/LMS Adeeb Tech Lab.png',
      'color': Color(0xFF8B5CF6),
    },
    {
      'title': 'IUB Portals All in One',
      'url': 'https://iub-portals-all-in-one-website.vercel.app/',
      'image': 'assets/portal_icons/IUB Portals All in One.png',
      'color': Color(0xFF06B6D4),
    },
    {
      'title': 'Student Verification',
      'url': 'https://computercoursesbwp.blogspot.com/',
      'image': 'assets/portal_icons/verification.png',
      'color': Color(0xFFEF4444),
    },
  ];

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF222D38) : const Color(0xFFF5F5F5);

    return Scaffold(
      backgroundColor: bgColor,
      body: Stack(
        children: [
          _buildHeader(),
          Positioned(
            top: MediaQuery.of(context).viewPadding.top + 90,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(28),
                  topRight: Radius.circular(28),
                ),
              ),
              child: _buildBody(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        24,
        MediaQuery.of(context).viewPadding.top + 16,
        24,
        20,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFFF8E01),
            Color(0xFFFF9800),
            Color(0xFFFFB74D),
            Color(0xFFFFFFFF),
          ],
          stops: [0.0, 0.25, 0.6, 1.0],
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.25),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.language_rounded, color: Colors.white, size: 24),
              ),
              const SizedBox(width: 14),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Portals',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: -0.3,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text(
                      'Your gateway to career & learning',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverPadding(
          padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
          sliver: SliverGrid(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.85,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            delegate: SliverChildBuilderDelegate(
              (context, index) => _buildPortalCard(_portals[index]),
              childCount: _portals.length,
            ),
          ),
        ),
        const SliverToBoxAdapter(child: SizedBox(height: 120)),
      ],
    );
  }

  Widget _buildPortalCard(Map<String, dynamic> portal) {
    final color = portal['color'] as Color;
    final imagePath = portal['image'] as String;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardBg = isDark ? const Color(0xFF2E3A47) : Colors.white;
    final textColor = isDark ? Colors.white : const Color(0xFF1A1A2E);

    return GestureDetector(
      onTap: () => context.push('/webview', extra: {
        'url': portal['url'] as String,
        'title': portal['title'] as String,
      }),
      child: Container(
        decoration: BoxDecoration(
          color: cardBg,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.06),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: color.withValues(alpha: isDark ? 0.25 : 0.12),
                border: Border.all(color: color.withValues(alpha: 0.3), width: 2),
              ),
              child: ClipOval(
                child: Image.asset(
                  imagePath,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Icon(
                    Icons.language_rounded,
                    color: color,
                    size: 28,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Text(
                portal['title'] as String,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: textColor,
                  height: 1.3,
                ),
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Container(
                width: double.infinity,
                height: 32,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [color, color.withValues(alpha: 0.8)],
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Center(
                  child: Text(
                    'Visit',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
