import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/providers/auth_provider.dart';
import '../providers/video_providers.dart';
import '../widgets/home_bottom_nav_bar.dart';

/// Home screen with orange gradient header, category icons, and course grid
class DashboardScreen extends ConsumerStatefulWidget {
  const DashboardScreen({super.key});

  @override
  ConsumerState<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends ConsumerState<DashboardScreen>
    with SingleTickerProviderStateMixin {
  int _currentNavIndex = 0;

  late final AnimationController _taglineBlinkController;
  String _taglineText = '';
  static const String _fullTagline = 'LEARN · BUILD · GROW';
  int _taglineCharIndex = 0;

  // Orange theme colors with white shade effect
  static const Color _orangePrimary = Color(0xFFFF8E01);
  static const Color _orangeDark = Color(0xFFE68001);
  static const Color _orangeLight = Color(0xFFFFA333);

  // Category data
  static const _categories = [
    {'icon': Icons.computer_rounded, 'label': 'Computer', 'keywords': ['computer tips']},
    {'icon': Icons.facebook_rounded, 'label': 'Facebook', 'keywords': ['facebook']},
    {'icon': Icons.mail_rounded, 'label': 'Gmail', 'keywords': ['gmail']},
    {'icon': Icons.phone_android_rounded, 'label': 'Phone', 'keywords': ['phone']},
    {'icon': Icons.inventory_2_rounded, 'label': 'Unboxing', 'keywords': ['unboxing', 'gadget']},
    {'icon': Icons.chat_rounded, 'label': 'WhatsApp', 'keywords': ['whatsapp']},
    {'icon': Icons.school_rounded, 'label': 'Coach', 'keywords': ['coach']},
  ];

  // My Courses static data
  static const _myCourses = [
    {'image': 'assets/my_course/photoshop.png', 'title': 'Adobe Photoshop', 'subtitle': 'Adeeb Tech Lab', 'playlistId': 'PLOkWSy5Ba4pVDUlBhnVwaZNKvoMTOE0tS'},
    {'image': 'assets/my_course/coralDraw.png', 'title': 'CorelDraw', 'subtitle': 'Adeeb Tech Lab', 'playlistId': 'PLOkWSy5Ba4pXea1K_5lQMADrjiOA-s9iD'},
    {'image': 'assets/my_course/illistrater.png', 'title': 'Adobe Illustrator', 'subtitle': 'Adeeb Tech Lab', 'playlistId': 'PLOkWSy5Ba4pXXB0vHxSC0aVlCIBN5pTDI'},
    {'image': 'assets/my_course/after effect.png', 'title': 'After Effects', 'subtitle': 'Adeeb Tech Lab', 'playlistId': 'PLOkWSy5Ba4pUpnW7jyQpINQgqq1HtOqt8'},
    {'image': 'assets/my_course/primearpro.png', 'title': 'Premiere Pro', 'subtitle': 'Adeeb Tech Lab', 'playlistId': 'PLOkWSy5Ba4pW5V-yDyC5cy803bttuStuy'},
    {'image': 'assets/my_course/autocad.png', 'title': 'AutoCAD', 'subtitle': 'Adeeb Tech Lab', 'playlistId': 'PLOkWSy5Ba4pVPM2RxXZZt_i56_jMU2Bze'},
    {'image': 'assets/my_course/chief architect.png', 'title': 'Chief Architect', 'subtitle': 'Adeeb Tech Lab', 'playlistId': ''},
    {'image': 'assets/my_course/exel.png', 'title': 'MS Excel', 'subtitle': 'Adeeb Tech Lab', 'playlistId': 'PLOkWSy5Ba4pXjtq64Bu4Qa_g0V9K3LJBl'},
    {'image': 'assets/my_course/word.png', 'title': 'MS Word', 'subtitle': 'Adeeb Tech Lab', 'playlistId': 'PLOkWSy5Ba4pXv7LN0YdG-xCBP54eoedUn'},
    {'image': 'assets/my_course/MS power point Course.png', 'title': 'MS PowerPoint', 'subtitle': 'Adeeb Tech Lab', 'playlistId': 'PLOkWSy5Ba4pUpnW7jyQpINQgqq1HtOqt8'},
    {'image': 'assets/my_course/publisher.png', 'title': 'MS Publisher', 'subtitle': 'Adeeb Tech Lab', 'playlistId': 'PLOkWSy5Ba4pXK2ULiKOTyxn1EsDmWbe7X'},
    {'image': 'assets/my_course/gmail.png', 'title': 'Gmail', 'subtitle': 'Adeeb Tech Lab', 'playlistId': 'PLOkWSy5Ba4pUCMAWV03IfhbOlctwXqqNy'},
    {'image': 'assets/my_course/arduino.png', 'title': 'Arduino', 'subtitle': 'Adeeb Tech Lab', 'playlistId': 'PLOkWSy5Ba4pVZmOZlFBi6q8SRzMknZFt0'},
    {'image': 'assets/my_course/Kali Linux.png', 'title': 'Kali Linux', 'subtitle': 'Adeeb Tech Lab', 'playlistId': 'PLOkWSy5Ba4pVqWFOfHxwD98XLnW-o6XxS'},
  ];

  // Registration Form data
  static const _solutions = [
    {'title': 'LMS', 'icon': 'assets/registration_icons/LMS.png', 'color': Color(0xFF8B5CF6), 'count': 'Login', 'url': 'https://lms-adeeb-technology-lab.vercel.app/login'},
    {'title': 'Student', 'icon': 'assets/registration_icons/student.png', 'color': Color(0xFF1E88E5), 'count': 'Register', 'url': 'https://lms-adeeb-technology-lab.vercel.app/register/student'},
    {'title': 'Internship', 'icon': 'assets/registration_icons/internship.png', 'color': Color(0xFF4CAF50), 'count': 'Apply Now', 'url': 'https://lms-adeeb-technology-lab.vercel.app/register/internship'},
    {'title': 'Job', 'icon': 'assets/registration_icons/job.png', 'color': Color(0xFFFF9800), 'count': 'Apply Now', 'url': 'https://lms-adeeb-technology-lab.vercel.app/register/job'},
    {'title': 'Teacher', 'icon': 'assets/registration_icons/teacher.png', 'color': Color(0xFFEF4444), 'count': 'Register', 'url': 'https://lms-adeeb-technology-lab.vercel.app/register/teacher'},
  ];

  @override
  void initState() {
    super.initState();
    _taglineBlinkController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    )..repeat(reverse: true);

    _startTaglineTyping();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(playlistsNotifierProvider.notifier).loadPlaylists();
    });
  }

  void _startTaglineTyping() async {
    while (mounted) {
      _taglineCharIndex = 0;
      _taglineText = '';
      setState(() {});

      while (_taglineCharIndex < _fullTagline.length && mounted) {
        await Future.delayed(const Duration(milliseconds: 80));
        if (!mounted) return;
        setState(() {
          _taglineCharIndex++;
          _taglineText = _fullTagline.substring(0, _taglineCharIndex);
        });
      }

      await Future.delayed(const Duration(milliseconds: 1500));
      if (!mounted) return;

      while (_taglineCharIndex > 0 && mounted) {
        await Future.delayed(const Duration(milliseconds: 40));
        if (!mounted) return;
        setState(() {
          _taglineCharIndex--;
          _taglineText = _fullTagline.substring(0, _taglineCharIndex);
        });
      }

      await Future.delayed(const Duration(milliseconds: 500));
    }
  }

  @override
  void dispose() {
    _taglineBlinkController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authStateProvider);
    final user = authState.valueOrNull;
    final headerHeight = user != null ? 90.0 : 140.0;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF222D38) : const Color(0xFFF5F5F5);
    final cardColor = isDark ? const Color(0xFF2E3A47) : const Color(0xFFF5F5F5);

    return Scaffold(
      backgroundColor: bgColor,
      body: Stack(
        children: [
          // Orange gradient header
          _buildHeader(),
          // White card with rounded top corners
          Positioned(
            top: MediaQuery.of(context).viewPadding.top + headerHeight,
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              decoration: BoxDecoration(
                color: cardColor,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(28),
                  topRight: Radius.circular(28),
                ),
              ),
              child: Column(
                children: [
                  // Category icons row
                  _buildCategories(),
                  // Main scrollable content
                  Expanded(child: _buildContent()),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: HomeBottomNavBar(
        currentIndex: _currentNavIndex,
        onTap: _handleNavigation,
      ),
    );
  }

  /// Orange gradient header with user info or login/signup buttons
  Widget _buildHeader() {
    final authState = ref.watch(authStateProvider);
    final user = authState.valueOrNull;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        20,
        MediaQuery.of(context).viewPadding.top + 12,
        20,
        user != null ? 12 : 20,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFFF8E01), // Rich orange at top
            Color(0xFFFF9800), // Orange
            Color(0xFFFFB74D), // Light orange
            Color(0xFFFFFFFF), // White at bottom
          ],
          stops: [0.0, 0.25, 0.6, 1.0],
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),
      child: Column(
        children: [
          // Top row: Avatar, greeting/name, icons
          Row(
            children: [
              // User avatar
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2.5),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.15),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: CircleAvatar(
                  radius: 24,
                  backgroundColor: _orangeLight,
                  backgroundImage: user?.photoURL != null
                      ? NetworkImage(user!.photoURL!)
                      : null,
                  child: user?.photoURL == null
                      ? const Icon(Icons.person, size: 28, color: Colors.white)
                      : null,
                ),
              ),
              const SizedBox(width: 14),
              // Greeting and name (or app name if not logged in)
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      user != null ? 'Good Morning' : 'Welcome to',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Colors.white.withValues(alpha: 0.9),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      user != null ? (user.displayName ?? 'User') : 'Adeeb Tech Lab',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                        letterSpacing: -0.3,
                      ),
                    ),
                    if (user == null)
                      Row(
                        children: [
                          Text(
                            _taglineText,
                            style: TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.w500,
                              color: Colors.white.withValues(alpha: 0.8),
                              letterSpacing: 0.3,
                            ),
                          ),
                          AnimatedBuilder(
                            animation: _taglineBlinkController,
                            builder: (context, child) {
                              return Opacity(
                                opacity: _taglineBlinkController.value,
                                child: const Text(
                                  '|',
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.w500,
                                    color: Colors.white,
                                  ),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                  ],
                ),
              ),
              // Search icon
              _buildCircularIcon(
                icon: Icons.search_rounded,
                onTap: () => context.push('/search'),
              ),
              const SizedBox(width: 10),
              // Settings icon
              _buildCircularIcon(
                icon: Icons.settings_outlined,
                onTap: () => context.push('/account'),
              ),
            ],
          ),
          // Login/Sign Up buttons (only for non-logged-in users)
          if (user == null) ...[
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: SizedBox(
                    height: 40,
                    child: ElevatedButton(
                      onPressed: () => context.push('/login'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        foregroundColor: _orangeDark,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        'Login',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: SizedBox(
                    height: 40,
                    child: OutlinedButton(
                      onPressed: () => context.push('/login'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: const BorderSide(color: Colors.white, width: 1.5),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: const Text(
                        'Sign Up',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  /// Circular icon button with white semi-transparent background
  Widget _buildCircularIcon({
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.25),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: Colors.white, size: 20),
      ),
    );
  }

  /// Category icons row with labels - horizontally scrollable with proper spacing
  Widget _buildCategories() {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: SizedBox(
        height: 100,
        child: ListView.builder(
          scrollDirection: Axis.horizontal,
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.symmetric(horizontal: 16),
          itemCount: _categories.length,
          itemBuilder: (context, index) {
            final cat = _categories[index];
            return GestureDetector(
              onTap: () {
                if (cat['label'] == 'Coach') {
                  context.push('/coaches');
                  return;
                }
                final keywords = cat['keywords'] as List<String>;
                final playlistsState = ref.read(playlistsNotifierProvider);
                final matched = playlistsState.playlists.where((p) {
                  final titleLower = p.title.toLowerCase();
                  return p.videoCount > 0 && keywords.any((kw) => titleLower.contains(kw));
                }).toList();
                if (matched.isNotEmpty) {
                  final playlist = matched.first;
                  context.push('/course/${playlist.id}', extra: {
                    'title': playlist.title,
                    'thumbnailUrl': playlist.thumbnailUrl,
                  });
                }
              },
              child: Container(
                width: 80,
                margin: const EdgeInsets.only(right: 12),
                child: Column(
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: _orangePrimary.withValues(alpha: 0.2),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Icon(
                        cat['icon'] as IconData,
                        color: _orangeDark,
                        size: 26,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      cat['label'] as String,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w500,
                        color: Theme.of(context).brightness == Brightness.dark
                            ? Colors.white70
                            : const Color(0xFF4A4A4A),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  /// Main scrollable content
  Widget _buildContent() {
    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        // Registration Form section
        SliverToBoxAdapter(child: _buildSolutionsSection()),
        // My Courses section
        SliverToBoxAdapter(child: _buildCoursesSection()),
        const SliverToBoxAdapter(child: SizedBox(height: 100)),
      ],
    );
  }

  /// "Registration Form" section with cards
  Widget _buildSolutionsSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Registration Form',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.white
                      : const Color(0xFF1A1A2E),
                ),
              ),
              TextButton(
                onPressed: () {},
                child: const Text(
                  'Explore',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: _orangeDark,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 130,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              physics: const BouncingScrollPhysics(),
              itemCount: _solutions.length,
              itemBuilder: (context, index) {
                final sol = _solutions[index];
                return _SolutionCard(
                  iconPath: sol['icon'] as String,
                  title: sol['title'] as String,
                  subtitle: sol['count'] as String,
                  iconColor: sol['color'] as Color,
                  onTap: () => context.push('/webview', extra: {
                    'url': sol['url'] as String,
                    'title': sol['title'] as String,
                  }),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  /// "My Courses" section with local asset images
  Widget _buildCoursesSection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'My Courses',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.white
                      : const Color(0xFF1A1A2E),
                ),
              ),
              TextButton(
                onPressed: () {},
                child: const Text(
                  'See All',
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: _orangeDark,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 3,
              childAspectRatio: 0.85,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
            ),
            itemCount: _myCourses.length,
            itemBuilder: (context, index) {
              final course = _myCourses[index];
              return _CourseGridCard(
                assetPath: course['image'] as String,
                title: course['title'] as String,
                subtitle: course['subtitle'] as String,
                playlistId: course['playlistId'] as String,
                onTap: () {
                  final playlistId = course['playlistId'] as String;
                  if (playlistId.isNotEmpty) {
                    context.push('/course/$playlistId', extra: {
                      'title': course['title'] as String,
                    });
                  }
                },
              );
            },
          ),
        ],
      ),
    );
  }

  void _handleNavigation(int index) {
    setState(() => _currentNavIndex = index);
    switch (index) {
      case 0:
        break;
      case 1:
        context.push('/portals');
        break;
      case 2:
        context.push('/downloads');
        break;
      case 3:
        context.push('/about');
        break;
    }
  }
}

/// Registration solution card with icon, title, and subtitle
class _SolutionCard extends StatelessWidget {
  final String iconPath;
  final String title;
  final String subtitle;
  final Color iconColor;
  final VoidCallback? onTap;

  const _SolutionCard({
    required this.iconPath,
    required this.title,
    required this.subtitle,
    required this.iconColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardBg = isDark ? const Color(0xFF2E3A47) : Colors.white;
    final textColor = isDark ? Colors.white : const Color(0xFF1A1A2E);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 100,
        margin: const EdgeInsets.only(right: 10),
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
            Center(
              child: Image.asset(
                iconPath,
                width: 40,
                height: 40,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return Icon(Icons.image_outlined, size: 40, color: iconColor);
                },
              ),
            ),
            const SizedBox(height: 8),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w600,
                color: textColor,
                height: 1.3,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: const TextStyle(
                fontSize: 9,
                color: Color(0xFFFF8E01),
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Course grid card with rectangular asset image (no frame)
class _CourseGridCard extends StatelessWidget {
  final String assetPath;
  final String title;
  final String subtitle;
  final String playlistId;
  final VoidCallback? onTap;

  const _CourseGridCard({
    required this.assetPath,
    required this.title,
    required this.subtitle,
    required this.playlistId,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final cardBg = isDark ? const Color(0xFF2E3A47) : Colors.white;
    final textColor = isDark ? Colors.white : const Color(0xFF1A1A2E);

    return GestureDetector(
      onTap: onTap,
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
            const SizedBox(height: 10),
            // Centered image
            Image.asset(
              assetPath,
              width: 45,
              height: 45,
              fit: BoxFit.contain,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  width: 60,
                  height: 60,
                  color: isDark ? const Color(0xFF364352) : const Color(0xFFF0F0F0),
                  child: const Icon(Icons.play_arrow_rounded, size: 32, color: Color(0xFFBDBDBD)),
                );
              },
            ),
            const SizedBox(height: 10),
            // Title and subtitle centered below image
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Column(
                children: [
                  Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: textColor,
                      height: 1.3,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFFE68001),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
