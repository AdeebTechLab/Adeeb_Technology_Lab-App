import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/providers/auth_provider.dart';
import '../../../../core/providers/coaches_provider.dart';

/// Coach listing screen matching the reference design
/// Features: gradient header, category icons, coach grid with book buttons
class CoachListingScreen extends ConsumerStatefulWidget {
  const CoachListingScreen({super.key});

  @override
  ConsumerState<CoachListingScreen> createState() => _CoachListingScreenState();
}

class _CoachListingScreenState extends ConsumerState<CoachListingScreen> {
  // Orange theme colors
  static const Color _orangePrimary = Color(0xFFFF8E01);
  static const Color _orangeDark = Color(0xFFE68001);
  static const Color _orangeLight = Color(0xFFFFA333);
  static const Color _orangeGradientStart = Color(0xFFFF8E01);
  static const Color _orangeGradientEnd = Color(0xFFE68001);

  String _selectedCategory = 'All';

  // Category data
  static const _categories = [
    {'icon': Icons.psychology_outlined, 'label': 'Life Coach', 'filter': 'Life Coach'},
    {'icon': Icons.heart_broken_outlined, 'label': 'Breakup Coach', 'filter': 'Breakup Coach'},
    {'icon': Icons.family_restroom_outlined, 'label': 'Parenting Coach', 'filter': 'Parenting Coach'},
    {'icon': Icons.grid_view_rounded, 'label': 'More', 'filter': 'All'},
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(coachesProvider.notifier).loadCoaches();
    });
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authStateProvider);
    final user = authState.valueOrNull;
    final coachesState = ref.watch(coachesProvider);

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: Column(
        children: [
          // Gradient header with user info
          _buildHeader(context, user),
          // Category icons row
          _buildCategories(),
          // Coach list section
          Expanded(child: _buildCoachList(coachesState)),
        ],
      ),
    );
  }

  /// Header section with gradient background, avatar, greeting, and action icons
  Widget _buildHeader(BuildContext context, dynamic user) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.fromLTRB(
        20,
        MediaQuery.of(context).viewPadding.top + 16,
        20,
        24,
      ),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [_orangeGradientStart, _orangeGradientEnd],
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(28),
          bottomRight: Radius.circular(28),
        ),
      ),
      child: Row(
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
          // Greeting and name
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  user != null ? 'Good Morning' : 'Welcome',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: Colors.white.withValues(alpha: 0.9),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  user != null ? (user.displayName ?? 'User') : 'Guest',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                    letterSpacing: -0.3,
                  ),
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
          // Notification icon
          _buildCircularIcon(
            icon: Icons.notifications_outlined,
            onTap: () {},
          ),
        ],
      ),
    );
  }

  /// Circular icon button with white background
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

  /// Category icons row with labels
  Widget _buildCategories() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: _categories.map((cat) {
          final isSelected = _selectedCategory == cat['filter'];
          return GestureDetector(
            onTap: () {
              setState(() {
                _selectedCategory = cat['filter'] as String;
              });
              if (cat['filter'] != 'All') {
                ref.read(coachesProvider.notifier).loadCoachesByCategory(cat['filter'] as String);
              } else {
                ref.read(coachesProvider.notifier).loadCoaches();
              }
            },
            child: Column(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: isSelected ? _orangePrimary : Colors.white,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: _orangePrimary.withValues(alpha: isSelected ? 0.3 : 0.2),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Icon(
                    cat['icon'] as IconData,
                    color: isSelected ? Colors.white : _orangeDark,
                    size: 26,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  cat['label'] as String,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                    color: isSelected ? _orangeDark : const Color(0xFF4A4A4A),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  /// Coach list section with header and grid
  Widget _buildCoachList(CoachesState coachesState) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Section header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'List of coach',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1A1A2E),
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
          const SizedBox(height: 8),
          // Coach grid
          Expanded(
            child: _buildCoachContent(coachesState),
          ),
        ],
      ),
    );
  }

  /// Build coach content based on state
  Widget _buildCoachContent(CoachesState coachesState) {
    if (coachesState.isLoading) {
      return const Center(
        child: CircularProgressIndicator(color: _orangePrimary),
      );
    }

    if (coachesState.error != null) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.error_outline, size: 48, color: Colors.red),
            const SizedBox(height: 12),
            Text(
              'Failed to load coaches',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              onPressed: () {
                ref.read(coachesProvider.notifier).loadCoaches();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: _orangePrimary,
                foregroundColor: Colors.white,
              ),
              child: const Text('Retry'),
            ),
          ],
        ),
      );
    }

    if (coachesState.coaches.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.people_outline, size: 48, color: Colors.grey[400]),
            const SizedBox(height: 12),
            Text(
              'No coaches found',
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.only(bottom: 16),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        childAspectRatio: 0.78,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemCount: coachesState.coaches.length,
      itemBuilder: (context, index) {
        final coach = coachesState.coaches[index];
        return _CoachCard(
          name: coach.name,
          specialty: coach.specialty,
          avatarUrl: coach.avatarUrl,
          primaryColor: _orangePrimary,
          darkColor: _orangeDark,
        );
      },
    );
  }
}

/// Individual coach card with avatar, name, specialty, and book button
class _CoachCard extends StatelessWidget {
  final String name;
  final String specialty;
  final String avatarUrl;
  final Color primaryColor;
  final Color darkColor;

  const _CoachCard({
    required this.name,
    required this.specialty,
    required this.avatarUrl,
    required this.primaryColor,
    required this.darkColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.06),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Stack(
        children: [
          // Content
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Avatar with border
                Container(
                  width: 72,
                  height: 72,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: primaryColor.withValues(alpha: 0.3),
                      width: 2.5,
                    ),
                  ),
                  child: ClipOval(
                    child: avatarUrl.isNotEmpty
                        ? Image.network(
                            avatarUrl,
                            width: 68,
                            height: 68,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                color: const Color(0xFFF0F0F0),
                                child: const Icon(Icons.person, size: 32, color: Color(0xFFBDBDBD)),
                              );
                            },
                          )
                        : Container(
                            color: const Color(0xFFF0F0F0),
                            child: const Icon(Icons.person, size: 32, color: Color(0xFFBDBDBD)),
                          ),
                  ),
                ),
                const SizedBox(height: 10),
                // Name
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1A1A2E),
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 2),
                // Specialty
                Text(
                  specialty,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: darkColor,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 10),
                // Book button
                SizedBox(
                  width: double.infinity,
                  height: 32,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: primaryColor,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                    child: const Text(
                      'Book',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          // Heart/favorite icon
          Positioned(
            top: 8,
            right: 8,
            child: Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.08),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const Icon(
                Icons.favorite_border_rounded,
                size: 16,
                color: Color(0xFFBDBDBD),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
