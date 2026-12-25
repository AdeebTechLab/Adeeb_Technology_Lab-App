import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/providers/auth_provider.dart';
import '../../../../core/providers/theme_provider.dart';
import '../../../../core/services/user_service.dart';

class AccountScreen extends ConsumerStatefulWidget {
  const AccountScreen({super.key});

  @override
  ConsumerState<AccountScreen> createState() => _AccountScreenState();
}

class _AccountScreenState extends ConsumerState<AccountScreen> {
  bool _enableNotifications = true;
  bool _emailNotifications = true;
  bool _pushNotifications = true;
  bool _autoPlay = true;
  bool _downloadWifiOnly = true;
  Map<String, dynamic>? _firestoreUserData;

  @override
  void initState() {
    super.initState();
    _loadFirestoreData();
  }

  Future<void> _loadFirestoreData() async {
    final userService = UserService();
    final data = await userService.getUserData();
    if (data != null && mounted) {
      setState(() => _firestoreUserData = data);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final authState = ref.watch(authStateProvider);
    final themeMode = ref.watch(themeModeProvider);

    return Scaffold(
      backgroundColor: isDark ? AppColors.background : const Color(0xFFF5F5F5),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(context, isDark),
            Expanded(
              child: ListView(
                physics: const BouncingScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 20),
                children: [
                  const SizedBox(height: 8),
                  if (authState.valueOrNull != null) ...[
                    _buildProfileCard(authState.valueOrNull!, isDark),
                    const SizedBox(height: 20),
                  ] else ...[
                    _buildSignInCard(isDark),
                    const SizedBox(height: 20),
                  ],
                  _buildSection(
                    title: 'Account',
                    icon: Icons.person_outline_rounded,
                    isDark: isDark,
                    children: [
                      _buildNavTile(
                        icon: Icons.person_outline_rounded,
                        title: 'Profile Information',
                        subtitle: 'Edit your personal details',
                        isDark: isDark,
                        onTap: () async {
                          await context.push('/profile-edit');
                          _loadFirestoreData();
                        },
                      ),
                      _buildNavTile(
                        icon: Icons.shield_outlined,
                        title: 'Privacy & Security',
                        subtitle: 'Manage your privacy settings',
                        isDark: isDark,
                        onTap: () => _showPrivacySheet(context, isDark),
                      ),
                      _buildNavTile(
                        icon: Icons.workspace_premium_outlined,
                        title: 'Subscription',
                        subtitle: 'Manage your subscription plan',
                        isDark: isDark,
                        onTap: () {},
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  _buildSection(
                    title: 'Notifications',
                    icon: Icons.notifications_outlined,
                    isDark: isDark,
                    children: [
                      _buildToggleTile(
                        icon: Icons.notifications_outlined,
                        title: 'Enable Notifications',
                        subtitle: 'Receive push notifications',
                        value: _enableNotifications,
                        onChanged: (v) => setState(() => _enableNotifications = v),
                        isDark: isDark,
                      ),
                      _buildToggleTile(
                        icon: Icons.email_outlined,
                        title: 'Email Notifications',
                        subtitle: 'Receive updates via email',
                        value: _emailNotifications,
                        onChanged: (v) => setState(() => _emailNotifications = v),
                        isDark: isDark,
                      ),
                      _buildToggleTile(
                        icon: Icons.notifications_active_outlined,
                        title: 'Push Notifications',
                        subtitle: 'Receive push notifications',
                        value: _pushNotifications,
                        onChanged: (v) => setState(() => _pushNotifications = v),
                        isDark: isDark,
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  _buildSection(
                    title: 'Learning Preferences',
                    icon: Icons.book_outlined,
                    isDark: isDark,
                    children: [
                      _buildNavTile(
                        icon: Icons.language_rounded,
                        title: 'Language',
                        subtitle: 'Coming in next update',
                        trailing: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFF8E01).withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Text(
                            'Soon',
                            style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Color(0xFFFF8E01)),
                          ),
                        ),
                        isDark: isDark,
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('This feature will be available in the next update'),
                              backgroundColor: Color(0xFFFF8E01),
                            ),
                          );
                        },
                      ),
                      _buildNavTile(
                        icon: Icons.videocam_outlined,
                        title: 'Video Quality',
                        subtitle: 'Coming in next update',
                        trailing: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFF8E01).withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Text(
                            'Soon',
                            style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: Color(0xFFFF8E01)),
                          ),
                        ),
                        isDark: isDark,
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('This feature will be available in the next update'),
                              backgroundColor: Color(0xFFFF8E01),
                            ),
                          );
                        },
                      ),
                      _buildToggleTile(
                        icon: Icons.play_circle_outline_rounded,
                        title: 'Auto-play Videos',
                        subtitle: 'Automatically play course videos',
                        value: _autoPlay,
                        onChanged: (v) => setState(() => _autoPlay = v),
                        isDark: isDark,
                      ),
                      _buildToggleTile(
                        icon: Icons.wifi_outlined,
                        title: 'Download over WiFi only',
                        subtitle: 'Save mobile data',
                        value: _downloadWifiOnly,
                        onChanged: (v) => setState(() => _downloadWifiOnly = v),
                        isDark: isDark,
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  _buildSection(
                    title: 'Appearance',
                    icon: Icons.palette_outlined,
                    isDark: isDark,
                    children: [
                      _buildToggleTile(
                        icon: Icons.dark_mode_outlined,
                        title: 'Dark Mode',
                        subtitle: 'Switch to dark theme',
                        value: themeMode == ThemeMode.dark,
                        onChanged: (v) {
                          ref.read(themeModeProvider.notifier).state =
                              v ? ThemeMode.dark : ThemeMode.light;
                        },
                        isDark: isDark,
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  _buildSection(
                    title: 'Support',
                    icon: Icons.headset_mic_outlined,
                    isDark: isDark,
                    children: [
                      _buildNavTile(
                        icon: Icons.help_outline_rounded,
                        title: 'Help Center',
                        subtitle: 'Get help and find answers',
                        isDark: isDark,
                        onTap: () => _showHelpCenter(context, isDark),
                      ),
                      _buildNavTile(
                        icon: Icons.chat_bubble_outline_rounded,
                        title: 'Contact Support',
                        subtitle: 'Get in touch with our team',
                        isDark: isDark,
                        onTap: () => _showContactSupport(context, isDark),
                      ),
                      _buildNavTile(
                        icon: Icons.star_outline_rounded,
                        title: 'Rate App',
                        subtitle: 'Rate us on the app store',
                        isDark: isDark,
                        onTap: () => _launchPlayStore(),
                      ),
                      _buildNavTile(
                        icon: Icons.share_outlined,
                        title: 'Share App',
                        subtitle: 'Share with friends and family',
                        isDark: isDark,
                        onTap: () => _shareApp(),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  _buildSection(
                    title: 'About',
                    icon: Icons.info_outline_rounded,
                    isDark: isDark,
                    children: [
                      _buildNavTile(
                        icon: Icons.description_outlined,
                        title: 'Terms of Service',
                        subtitle: 'Read our terms and conditions',
                        isDark: isDark,
                        onTap: () => _showTermsOfService(context, isDark),
                      ),
                      _buildNavTile(
                        icon: Icons.shield_outlined,
                        title: 'Privacy Policy',
                        subtitle: 'Read our privacy policy',
                        isDark: isDark,
                        onTap: () => _showPrivacyPolicy(context, isDark),
                      ),
                      _buildNavTile(
                        icon: Icons.info_outline_rounded,
                        title: 'App Version',
                        subtitle: 'Version 1.8.0',
                        isDark: isDark,
                        onTap: () {},
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  if (authState.valueOrNull != null)
                    _buildSignOutButton(context, ref, isDark)
                  else
                    _buildLoginButton(context, isDark),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, bool isDark) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            child: Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: isDark ? const Color(0xFF1E293B) : Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isDark ? AppColors.glassBorder : const Color(0xFFE5E7EB),
                ),
              ),
              child: Icon(
                Icons.arrow_back_ios_rounded,
                size: 18,
                color: isDark ? AppColors.textSecondary : const Color(0xFF64748B),
              ),
            ),
          ),
          const Spacer(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                'Settings',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w700,
                  color: isDark ? AppColors.textPrimary : const Color(0xFF1E293B),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildProfileCard(dynamic user, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: _cardDecoration(isDark),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.primary, width: 2),
            ),
            child: ClipOval(
              child: user.photoURL != null
                  ? CachedNetworkImage(
                      imageUrl: user.photoURL!,
                      fit: BoxFit.cover,
                      placeholder: (ctx, url) => const Center(
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                      errorWidget: (ctx, url, err) => Container(
                        color: AppColors.primary.withValues(alpha: 0.15),
                        child: const Icon(Icons.person_rounded, color: AppColors.primary, size: 24),
                      ),
                    )
                  : Container(
                      color: AppColors.primary.withValues(alpha: 0.15),
                      child: const Icon(Icons.person_rounded, color: AppColors.primary, size: 24),
                    ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _firestoreUserData?['displayName'] as String? ?? user.displayName ?? user.email?.split('@').first ?? 'User',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: isDark ? AppColors.textPrimary : const Color(0xFF1E293B),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  user.email ?? '',
                  style: TextStyle(
                    fontSize: 13,
                    color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
                  ),
                ),
                if ((_firestoreUserData?['phoneNumber'] as String? ?? '').isNotEmpty) ...[
                  const SizedBox(height: 2),
                  Text(
                    _firestoreUserData!['phoneNumber'] as String,
                    style: TextStyle(
                      fontSize: 12,
                      color: isDark ? const Color(0xFF64748B) : const Color(0xFF94A3B8),
                    ),
                  ),
                ],
              ],
            ),
          ),
          Icon(Icons.chevron_right_rounded, color: isDark ? AppColors.textMuted : const Color(0xFF94A3B8)),
        ],
      ),
    );
  }

  Widget _buildSection({
    required String title,
    required IconData icon,
    required bool isDark,
    required List<Widget> children,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: BoxDecoration(
                color: const Color(0xFFFF8E01).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(icon, size: 18, color: const Color(0xFFFF8E01)),
            ),
            const SizedBox(width: 10),
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w700,
                color: isDark ? AppColors.textPrimary : const Color(0xFF1E293B),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          decoration: _cardDecoration(isDark),
          child: Column(
            children: [
              for (int i = 0; i < children.length; i++) ...[
                children[i],
                if (i < children.length - 1)
                  Divider(
                    height: 1,
                    indent: 56,
                    color: isDark
                        ? Colors.white.withValues(alpha: 0.06)
                        : const Color(0xFFF1F5F9),
                  ),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildNavTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool isDark,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(icon, size: 20, color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B)),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                      color: isDark ? AppColors.textPrimary : const Color(0xFF1E293B),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12,
                      color: isDark ? const Color(0xFF64748B) : const Color(0xFF94A3B8),
                    ),
                  ),
                ],
              ),
            ),
            if (trailing != null)
              trailing
            else
              Icon(
                Icons.chevron_right_rounded,
                size: 20,
                color: isDark ? const Color(0xFF64748B) : const Color(0xFF94A3B8),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildToggleTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
    required bool isDark,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          Icon(icon, size: 20, color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w500,
                    color: isDark ? AppColors.textPrimary : const Color(0xFF1E293B),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    color: isDark ? const Color(0xFF64748B) : const Color(0xFF94A3B8),
                  ),
                ),
              ],
            ),
          ),
          Transform.scale(
            scale: 0.85,
            child: Switch(
              value: value,
              onChanged: onChanged,
              activeThumbColor: Colors.white,
              activeTrackColor: const Color(0xFFFF8E01),
              inactiveThumbColor: Colors.white,
              inactiveTrackColor: isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSignInCard(bool isDark) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: _cardDecoration(isDark),
      child: Column(
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primary.withValues(alpha: 0.1),
            ),
            child: const Icon(Icons.person_outline_rounded, size: 32, color: AppColors.primary),
          ),
          const SizedBox(height: 14),
          Text(
            'Sign in to your account',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: isDark ? AppColors.textPrimary : const Color(0xFF1E293B),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Access your profile, courses, and progress',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13,
              color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
            ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            height: 46,
            child: ElevatedButton(
              onPressed: () => context.push('/login'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Sign In', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            width: double.infinity,
            height: 46,
            child: OutlinedButton(
              onPressed: () => context.push('/login'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primary,
                side: const BorderSide(color: AppColors.primary, width: 1.5),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Create Account', style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoginButton(BuildContext context, bool isDark) {
    return GestureDetector(
      onTap: () => context.push('/login'),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.primary.withValues(alpha: 0.1),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.primary.withValues(alpha: 0.3)),
        ),
        child: const Center(
          child: Text(
            'Sign In',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.primary),
          ),
        ),
      ),
    );
  }

  Widget _buildSignOutButton(BuildContext context, WidgetRef ref, bool isDark) {
    return GestureDetector(
      onTap: () async {
        final confirmed = await showDialog<bool>(
          context: context,
          builder: (ctx) => AlertDialog(
            backgroundColor: isDark ? const Color(0xFF1E293B) : Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            title: Text(
              'Sign Out',
              style: TextStyle(color: isDark ? AppColors.textPrimary : const Color(0xFF1E293B)),
            ),
            content: Text(
              'Are you sure you want to sign out?',
              style: TextStyle(color: isDark ? AppColors.textSecondary : const Color(0xFF64748B)),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(ctx, false),
                child: Text('Cancel', style: TextStyle(color: isDark ? AppColors.textSecondary : const Color(0xFF64748B))),
              ),
              TextButton(
                onPressed: () => Navigator.pop(ctx, true),
                child: Text('Sign Out', style: TextStyle(color: isDark ? AppColors.textSecondary : const Color(0xFF64748B))),
              ),
            ],
          ),
        );
        if (confirmed == true && context.mounted) {
          await ref.read(authServiceProvider).signOut();
          if (context.mounted) context.go('/home');
        }
      },
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: isDark ? AppColors.error.withValues(alpha: 0.1) : AppColors.error.withValues(alpha: 0.05),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.error.withValues(alpha: 0.3)),
        ),
        child: const Center(
          child: Text(
            'Sign Out',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.error),
          ),
        ),
      ),
    );
  }

  BoxDecoration _cardDecoration(bool isDark) {
    return BoxDecoration(
      color: isDark ? const Color(0xFF1E293B) : Colors.white,
      borderRadius: BorderRadius.circular(14),
      border: Border.all(
        color: isDark ? Colors.white.withValues(alpha: 0.06) : const Color(0xFFE5E7EB),
      ),
    );
  }

  void _showPrivacySheet(BuildContext context, bool isDark) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) => _PrivacySheet(isDark: isDark),
    );
  }

  void _showHelpCenter(BuildContext context, bool isDark) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) => DraggableScrollableSheet(
        initialChildSize: 0.85,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        builder: (ctx, scrollController) => Container(
          decoration: BoxDecoration(
            color: isDark ? AppColors.background : Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: ListView(
            controller: scrollController,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.textMuted : const Color(0xFFD1D5DB),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.pop(ctx),
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Icon(Icons.close_rounded, size: 20, color: isDark ? AppColors.textSecondary : const Color(0xFF64748B)),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    'Help Center',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: isDark ? AppColors.textPrimary : const Color(0xFF1E293B)),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              _buildHelpItem(
                icon: Icons.info_outline_rounded,
                title: 'About Adeeb Tech Lab',
                description: 'Adeeb Technology Lab is a leading tech education platform providing high-quality courses on programming, web development, mobile app development, and modern technologies. Our mission is to make tech education accessible to everyone.',
                isDark: isDark,
              ),
              const SizedBox(height: 16),
              _buildHelpItem(
                icon: Icons.email_outlined,
                title: 'Email Support',
                description: 'info.AdeebTechLab@gmail.com\nWe respond within 24 hours.',
                isDark: isDark,
              ),
              const SizedBox(height: 16),
              _buildHelpItem(
                icon: Icons.phone_outlined,
                title: 'Phone Support',
                description: '03092333121\nAvailable Mon-Sat, 9AM-6PM',
                isDark: isDark,
              ),
              const SizedBox(height: 16),
              _buildHelpItem(
                icon: Icons.school_outlined,
                title: 'Our Courses',
                description: 'We offer courses in:\n- Flutter & Dart Development\n- Web Development (HTML, CSS, JS)\n- Python Programming\n- UI/UX Design\n- And many more tech topics!',
                isDark: isDark,
              ),
              const SizedBox(height: 16),
              _buildHelpItem(
                icon: Icons.language_rounded,
                title: 'Visit Our Website',
                description: 'www.adeebtechlab.com',
                isDark: isDark,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHelpItem({
    required IconData icon,
    required String title,
    required String description,
    required bool isDark,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF1E293B) : Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isDark ? Colors.white.withValues(alpha: 0.06) : const Color(0xFFE5E7EB),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: const Color(0xFF6366F1).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 20, color: const Color(0xFF6366F1)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: isDark ? AppColors.textPrimary : const Color(0xFF1E293B),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.5,
                    color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showContactSupport(BuildContext context, bool isDark) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) => DraggableScrollableSheet(
        initialChildSize: 0.5,
        minChildSize: 0.3,
        maxChildSize: 0.7,
        builder: (ctx, scrollController) => Container(
          decoration: BoxDecoration(
            color: isDark ? AppColors.background : Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: ListView(
            controller: scrollController,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.textMuted : const Color(0xFFD1D5DB),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Contact Support',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: isDark ? AppColors.textPrimary : const Color(0xFF1E293B)),
              ),
              const SizedBox(height: 20),
              _buildContactTile(
                icon: Icons.email_outlined,
                title: 'Email Support',
                subtitle: 'Info.AdeebTechLab@gmail.com\nWe respond within 24 hours.',
                onTap: () async {
                  final Uri emailUri = Uri(
                    scheme: 'mailto',
                    path: 'Info.AdeebTechLab@gmail.com',
                    query: 'subject=Adeeb Tech Lab - Support Request&body=Hello Adeeb Tech Lab Team,',
                  );
                  if (await canLaunchUrl(emailUri)) await launchUrl(emailUri);
                },
                isDark: isDark,
              ),
              const SizedBox(height: 12),
              _buildContactTile(
                icon: Icons.phone_outlined,
                title: 'Phone Support',
                subtitle: '03092333121\nAvailable Mon-Sat, 9AM-6PM',
                onTap: () async {
                  final Uri phoneUri = Uri(scheme: 'tel', path: '03092333121');
                  if (await canLaunchUrl(phoneUri)) await launchUrl(phoneUri);
                },
                isDark: isDark,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildContactTile({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
    required bool isDark,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1E293B) : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isDark ? Colors.white.withValues(alpha: 0.06) : const Color(0xFFE5E7EB),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: const Color(0xFF6366F1).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, size: 20, color: const Color(0xFF6366F1)),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      color: isDark ? AppColors.textPrimary : const Color(0xFF1E293B),
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 13,
                      height: 1.5,
                      color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showTermsOfService(BuildContext context, bool isDark) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) => DraggableScrollableSheet(
        initialChildSize: 0.85,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        builder: (ctx, scrollController) => Container(
          decoration: BoxDecoration(
            color: isDark ? AppColors.background : Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: ListView(
            controller: scrollController,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
            children: [
              Center(
                child: Container(
                  width: 40, height: 4,
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.textMuted : const Color(0xFFD1D5DB),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Terms of Service',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: isDark ? AppColors.textPrimary : const Color(0xFF1E293B)),
              ),
              const SizedBox(height: 20),
              Text(
                'Welcome to Adeeb Tech Lab. By using our app, you agree to the following terms:\n\n'
                '1. Acceptance of Terms\n'
                'By accessing or using the Adeeb Tech Lab application, you agree to be bound by these Terms of Service.\n\n'
                '2. User Accounts\n'
                'You are responsible for maintaining the confidentiality of your account credentials and for all activities that occur under your account.\n\n'
                '3. Content Usage\n'
                'All courses, videos, and educational content are the intellectual property of Adeeb Tech Lab. You may not redistribute, sell, or share content without explicit permission.\n\n'
                '4. User Conduct\n'
                'You agree not to misuse the app, interfere with its operations, or attempt to access it using unauthorized methods.\n\n'
                '5. Privacy\n'
                'Your use of the app is also governed by our Privacy Policy, which is incorporated into these terms by reference.\n\n'
                '6. Limitation of Liability\n'
                'Adeeb Tech Lab shall not be liable for any indirect, incidental, or consequential damages arising from your use of the app.\n\n'
                '7. Changes to Terms\n'
                'We reserve the right to modify these terms at any time. Continued use of the app after changes constitutes acceptance of the new terms.\n\n'
                '8. Contact\n'
                'For questions about these Terms, contact us at Info.AdeebTechLab@gmail.com',
                style: TextStyle(
                  fontSize: 14,
                  height: 1.6,
                  color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showPrivacyPolicy(BuildContext context, bool isDark) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (ctx) => DraggableScrollableSheet(
        initialChildSize: 0.85,
        minChildSize: 0.5,
        maxChildSize: 0.95,
        builder: (ctx, scrollController) => Container(
          decoration: BoxDecoration(
            color: isDark ? AppColors.background : Colors.white,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: ListView(
            controller: scrollController,
            physics: const BouncingScrollPhysics(),
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
            children: [
              Center(
                child: Container(
                  width: 40, height: 4,
                  decoration: BoxDecoration(
                    color: isDark ? AppColors.textMuted : const Color(0xFFD1D5DB),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Text(
                'Privacy Policy',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: isDark ? AppColors.textPrimary : const Color(0xFF1E293B)),
              ),
              const SizedBox(height: 20),
              Text(
                'At Adeeb Tech Lab, we value your privacy. This Privacy Policy explains how we collect, use, and protect your information.\n\n'
                '1. Information We Collect\n'
                '- Account Information: Name, email address, and profile photo when you sign up.\n'
                '- Usage Data: Courses viewed, progress, and app interaction patterns.\n'
                '- Device Information: Device type, OS version, and app version.\n\n'
                '2. How We Use Your Information\n'
                '- To provide and improve our educational services.\n'
                '- To personalize your learning experience.\n'
                '- To send course updates and notifications (if enabled).\n'
                '- To ensure app security and prevent fraud.\n\n'
                '3. Data Sharing\n'
                'We do not sell or share your personal data with third parties for marketing purposes. We may share anonymized analytics data to improve our services.\n\n'
                '4. Data Security\n'
                'We implement industry-standard security measures to protect your data. All data is encrypted in transit and at rest.\n\n'
                '5. Your Rights\n'
                '- You can update your profile information anytime.\n'
                '- You can request deletion of your account and data.\n'
                '- You can opt out of non-essential notifications.\n\n'
                '6. Children\'s Privacy\n'
                'Our app is not intended for children under 13. We do not knowingly collect data from children.\n\n'
                '7. Changes to This Policy\n'
                'We may update this policy from time to time. We will notify you of significant changes through the app.\n\n'
                '8. Contact Us\n'
                'For privacy-related inquiries, email us at Info.AdeebTechLab@gmail.com',
                style: TextStyle(
                  fontSize: 14,
                  height: 1.6,
                  color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _launchPlayStore() async {
    final Uri playStoreUri = Uri.parse('https://play.google.com/store/apps/details?id=com.adeebtechlab.apps&hl=en');
    try {
      await launchUrl(playStoreUri, mode: LaunchMode.externalApplication);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open Play Store'), backgroundColor: AppColors.error),
        );
      }
    }
  }

  Future<void> _shareApp() async {
    final Uri shareUri = Uri.parse('https://play.google.com/store/apps/details?id=com.adeebtechlab.apps&hl=en');
    try {
      await launchUrl(shareUri, mode: LaunchMode.externalApplication);
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open Play Store'), backgroundColor: AppColors.error),
        );
      }
    }
  }
}

class _PrivacySheet extends StatefulWidget {
  final bool isDark;
  const _PrivacySheet({required this.isDark});

  @override
  State<_PrivacySheet> createState() => _PrivacySheetState();
}

class _PrivacySheetState extends State<_PrivacySheet> {
  bool _profileVisibility = true;
  bool _courseProgress = true;
  bool _allowMessages = false;
  bool _dataCollection = true;
  bool _analytics = true;

  @override
  Widget build(BuildContext context) {
    final isDark = widget.isDark;
    return DraggableScrollableSheet(
      initialChildSize: 0.85,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (ctx, scrollController) => Container(
        decoration: BoxDecoration(
          color: isDark ? AppColors.background : Colors.white,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        ),
        child: ListView(
          controller: scrollController,
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: isDark ? AppColors.textMuted : const Color(0xFFD1D5DB),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(ctx),
                  child: Container(
                    width: 36,
                    height: 36,
                    decoration: BoxDecoration(
                      color: isDark ? const Color(0xFF1E293B) : const Color(0xFFF1F5F9),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(Icons.close_rounded, size: 20, color: isDark ? AppColors.textSecondary : const Color(0xFF64748B)),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  'Privacy & Security',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: isDark ? AppColors.textPrimary : const Color(0xFF1E293B)),
                ),
              ],
            ),
            const SizedBox(height: 24),
            _buildSectionHeader('Privacy', Icons.shield_outlined, isDark),
            const SizedBox(height: 12),
            _buildToggleTile('Profile Visibility', 'Allow others to see your profile', _profileVisibility, (v) => setState(() => _profileVisibility = v), isDark),
            _buildDivider(isDark),
            _buildToggleTile('Course Progress Visibility', 'Show your learning progress to others', _courseProgress, (v) => setState(() => _courseProgress = v), isDark),
            _buildDivider(isDark),
            _buildToggleTile('Allow Messages', 'Receive messages from other users', _allowMessages, (v) => setState(() => _allowMessages = v), isDark),
            const SizedBox(height: 24),
            _buildSectionHeader('Data & Analytics', Icons.analytics_outlined, isDark),
            const SizedBox(height: 12),
            _buildToggleTile('Data Collection', 'Allow us to collect usage data', _dataCollection, (v) => setState(() => _dataCollection = v), isDark),
            _buildDivider(isDark),
            _buildToggleTile('Analytics', 'Help improve the app with analytics', _analytics, (v) => setState(() => _analytics = v), isDark),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon, bool isDark) {
    return Row(
      children: [
        Container(
          width: 32, height: 32,
          decoration: BoxDecoration(color: const Color(0xFF6366F1).withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
          child: Icon(icon, size: 18, color: const Color(0xFF6366F1)),
        ),
        const SizedBox(width: 10),
        Text(title, style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700, color: isDark ? AppColors.textPrimary : const Color(0xFF1E293B))),
      ],
    );
  }

  Widget _buildToggleTile(String title, String subtitle, bool value, ValueChanged<bool> onChanged, bool isDark) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500, color: isDark ? AppColors.textPrimary : const Color(0xFF1E293B))),
                const SizedBox(height: 2),
                Text(subtitle, style: TextStyle(fontSize: 12, color: isDark ? const Color(0xFF64748B) : const Color(0xFF94A3B8))),
              ],
            ),
          ),
          Transform.scale(
            scale: 0.85,
            child: Switch(
              value: value,
              onChanged: onChanged,
              activeThumbColor: Colors.white,
              activeTrackColor: const Color(0xFFFF8E01),
              inactiveThumbColor: Colors.white,
              inactiveTrackColor: isDark ? const Color(0xFF334155) : const Color(0xFFE2E8F0),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDivider(bool isDark) {
    return Divider(height: 1, color: isDark ? Colors.white.withValues(alpha: 0.06) : const Color(0xFFF1F5F9));
  }
}
