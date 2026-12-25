import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:url_launcher/url_launcher.dart';
import 'dart:ui';
import '../../../../core/constants/app_colors.dart';

class TeamScreen extends StatelessWidget {
  const TeamScreen({super.key});

  static const _cloudinaryBase = 'https://res.cloudinary.com/adeeb-tech-lab/image/upload/v1782146420/lms/photos';

  static const _teamMembers = [
    {'name': 'Muqadas Zahrah', 'department': 'HR', 'image': 'https://res.cloudinary.com/adeeb-tech-lab/image/upload/v1774805466/lms/photos/bak7wi4cv6heliftp0mm.jpg', 'email': 'irshsipra01@gmail.com'},
    {'name': 'Rao Mehtab Ahmed', 'department': 'App Development', 'image': 'irjfkauo0rvvlalhsfah.jpg', 'email': 'rmehtab78678610@gmail.com'},
    {'name': 'Syed Ahmer Bukhari', 'department': 'App Development', 'image': 'xjtkmhv7tyxe3cktosp8.jpg', 'email': 'bukhariahmer66@gmail.com'},
    {'name': 'Faizan Musa', 'department': 'App Development', 'image': 'jbsu116y9j53cl6qpzv2.jpg', 'email': 'faizanmusaseo@gmail.com'},
    {'name': 'Noreen Fatima', 'department': 'App Development', 'image': '', 'email': 'noreenfatima9462@gmail.com'},
    {'name': 'Aftab Ahmad', 'department': 'Web Development', 'image': 'hp1rd3vwrmun4ma1oscp.jpg', 'email': 'aftab4912164@gmail.com'},
    {'name': 'Muhammad Talha Hussain', 'department': 'Web Development', 'image': 'dmnsnn2bwwoljmoxkgos.jpg', 'email': 'tj736973@gmail.com'},
    {'name': 'Ujala Hanif', 'department': 'Web Development', 'image': '', 'email': 'ujalahanif28@gmail.com'},
    {'name': 'Alizah Fatima', 'department': 'Office Work [IT] Documentation Management', 'image': 'wukylj247tkcrm0vnplx.jpg', 'email': 'aleezey92@gmail.com'},
    {'name': 'Sana Fiaz', 'department': 'Office Work [IT] Documentation Management', 'image': '', 'email': 'fiyazsana94@gmail.com'},
    {'name': 'Muhammad Mohsin Nehan', 'department': 'Office Work [IT] Documentation Management', 'image': 't1aahmoslh9ajlbdotfm.jpg', 'email': 'nehanmohsin890@gmail.com'},
    {'name': 'Manhal Chaudhary', 'department': 'YouTube Manager + Video Editor', 'image': 'egoxjdblk98pj7tr2w4f.jpg', 'email': 'chmanhal@gmail.com'},
    {'name': 'Sharyar', 'department': 'Graphic Designer', 'image': 'g3d6ta2cnzak2so1vl6p.jpg', 'email': 'sharyarqamar81@gmail.com'},
    {'name': 'Muhammad Zulqarnain', 'department': 'IOT', 'image': 'https://res.cloudinary.com/adeeb-tech-lab/image/upload/v1782146420/lms/photos/ezczno8pygceljszqkbg.jpg', 'email': 'alkarimroboticsofficial@gmail.com'},
    {'name': 'Furqan Ali', 'department': 'IOT', 'image': 'hjfxjix5yhxlqiyrbx6r.jpg', 'email': 'tigerbirds410@gmail.com'},
    {'name': 'Kashan Abid Magasi', 'department': 'AI & ML', 'image': 'khsmxabbeolgchslr8ji.jpg', 'email': 'chandkhan199014@gmail.com'},
    {'name': 'Dua Noor', 'department': 'AI & ML', 'image': '', 'email': 'dua.321.saad@gmail.com'},
    {'name': 'Muhammad Aryan Khan Niazi', 'department': 'AI & ML', 'image': 'onh7euzpm7y1chgatz3x.jpg', 'email': 'aryanniazi36@gmail.com'},
    {'name': 'Asma Iqbal', 'department': 'WordPress + Elementor', 'image': 'rdtdepqbtzdgqhmkqwbb.jpg', 'email': 'asmaiqbal777888@gmail.com'},
  ];

  static const _deptColors = {
    'Office Work [IT] Documentation Management': Color(0xFF1E88E5),
    'YouTube Manager + Video Editor': Color(0xFFF44336),
    'Web Development': Color(0xFF4CAF50),
    'App Development': Color(0xFF7C4DFF),
    'Graphic Designer': Color(0xFFFF9800),
    'IOT': Color(0xFF00BCD4),
    'AI & ML': Color(0xFFE91E63),
    'WordPress + Elementor': Color(0xFF2196F3),
    'HR': Color(0xFFE91E63),
  };

  static const _deptIcons = {
    'Office Work [IT] Documentation Management': Icons.assignment_rounded,
    'YouTube Manager + Video Editor': Icons.videocam_rounded,
    'Web Development': Icons.code_rounded,
    'App Development': Icons.phone_android_rounded,
    'Graphic Designer': Icons.palette_rounded,
    'IOT': Icons.router_rounded,
    'AI & ML': Icons.psychology_rounded,
    'WordPress + Elementor': Icons.web_rounded,
    'HR': Icons.groups_rounded,
  };

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final departments = <String>[];
    for (final m in _teamMembers) {
      if (!departments.contains(m['department'])) {
        departments.add(m['department']!);
      }
    }

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF222D38) : const Color(0xFFFFFFFF),
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(child: _buildHeader(context, isDark)),
            SliverToBoxAdapter(child: _buildTeamTitle(isDark)),
            SliverToBoxAdapter(child: _buildFounderCard(context, isDark)),
            SliverToBoxAdapter(child: _buildStats(isDark)),
            for (final dept in departments) ...[
              SliverToBoxAdapter(child: _buildDepartmentHeader(dept, isDark)),
              SliverToBoxAdapter(
                child: SizedBox(
                  height: 110,
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    scrollDirection: Axis.horizontal,
                    itemCount: _teamMembers.where((m) => m['department'] == dept).length,
                    separatorBuilder: (_, __) => const SizedBox(width: 10),
                    itemBuilder: (context, index) {
                      final membersInDept = _teamMembers.where((m) => m['department'] == dept).toList();
                      return _buildMemberCard(context, membersInDept[index], isDark);
                    },
                  ),
                ),
              ),
              const SliverToBoxAdapter(child: SizedBox(height: 8)),
            ],
            const SliverToBoxAdapter(child: SizedBox(height: 40)),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, bool isDark) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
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
        ],
      ),
    );
  }

  Widget _buildTeamTitle(bool isDark) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 20, 24, 16),
      child: Column(
        children: [
          Text(
            'Adeeb Tech Lab',
            style: TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w800,
              color: isDark ? AppColors.textPrimary : const Color(0xFF1E293B),
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: Color(0xFF4CAF50),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                'Our Interns & Team',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: isDark ? AppColors.textSecondary : const Color(0xFF64748B),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildFounderCard(BuildContext context, bool isDark) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
      child: GestureDetector(
        onTap: () => _showFounderDialog(context: context, isDark: isDark),
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: isDark
                  ? [const Color(0xFF1E293B), const Color(0xFF0F172A)]
                  : [const Color(0xFFF8FAFC), Colors.white],
            ),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: isDark ? AppColors.glassBorder : const Color(0xFFE2E8F0),
            ),
            boxShadow: [
              BoxShadow(
                color: const Color(0xFF1E88E5).withValues(alpha: 0.1),
                blurRadius: 20,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              Container(
                width: 64,
                height: 64,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: isDark ? AppColors.glassBorder : const Color(0xFFE2E8F0), width: 2),
                ),
                child: ClipOval(
                  child: Image.asset(
                    'assets/images/Salman Adeeb.jpg',
                    width: 64,
                    height: 64,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: const Color(0xFF1E88E5).withValues(alpha: 0.15),
                        child: const Icon(Icons.person_rounded, size: 32, color: Color(0xFF1E88E5)),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          'Salman Adeeb Yasin',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: isDark ? AppColors.textPrimary : const Color(0xFF1E293B),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'CEO of Adeeb Technology Lab',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                color: isDark ? AppColors.textSecondary : const Color(0xFF94A3B8),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStats(bool isDark) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
      child: Row(
        children: [
          _buildStatChip('${_teamMembers.length}', 'Members', const Color(0xFF1E88E5), isDark),
          const SizedBox(width: 12),
          _buildStatChip('${_deptColors.length}', 'Departments', const Color(0xFF7C4DFF), isDark),
        ],
      ),
    );
  }

  Widget _buildStatChip(String value, String label, Color color, bool isDark) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: color.withValues(alpha: isDark ? 0.15 : 0.08),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: color.withValues(alpha: 0.2)),
        ),
        child: Column(
          children: [
            Text(
              value,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w800,
                color: color,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: isDark ? AppColors.textSecondary : const Color(0xFF64748B),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDepartmentHeader(String dept, bool isDark) {
    final color = _deptColors[dept] ?? const Color(0xFF1E88E5);
    final icon = _deptIcons[dept] ?? Icons.group_rounded;
    final count = _teamMembers.where((m) => m['department'] == dept).length;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 18, color: color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              dept,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: isDark ? AppColors.textPrimary : const Color(0xFF1E293B),
              ),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '$count',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w700,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMemberCard(BuildContext context, Map<String, String> member, bool isDark) {
    final name = member['name']!;
    final dept = member['department']!;
    final imageUrl = member['image']!;
    final email = member['email']!;
    final color = _deptColors[dept] ?? const Color(0xFF1E88E5);

    final String fullImageUrl;
    if (imageUrl.isEmpty) {
      fullImageUrl = '';
    } else if (imageUrl.startsWith('http')) {
      fullImageUrl = imageUrl;
    } else {
      fullImageUrl = '$_cloudinaryBase/$imageUrl';
    }

    return GestureDetector(
      onTap: () => _showMemberDialog(
        context: context,
        name: name,
        department: dept,
        email: email,
        imageUrl: fullImageUrl,
        isDark: isDark,
      ),
      child: SizedBox(
        width: 80,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: color.withValues(alpha: 0.12),
                border: Border.all(
                  color: color.withValues(alpha: 0.5),
                  width: 2,
                ),
                boxShadow: [
                  BoxShadow(
                    color: color.withValues(alpha: 0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: ClipOval(
                child: fullImageUrl.isNotEmpty
                    ? CachedNetworkImage(
                        imageUrl: fullImageUrl,
                        width: 56,
                        height: 56,
                        fit: BoxFit.cover,
                        placeholder: (context, url) {
                          return Container(
                            color: color.withValues(alpha: 0.15),
                            child: Icon(Icons.person_rounded, size: 26, color: color),
                          );
                        },
                        errorWidget: (context, url, error) {
                          return Container(
                            color: color.withValues(alpha: 0.15),
                            child: Icon(Icons.person_rounded, size: 26, color: color),
                          );
                        },
                      )
                    : Container(
                        color: color.withValues(alpha: 0.15),
                        child: Icon(Icons.person_rounded, size: 26, color: color),
                      ),
              ),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Text(
                name.split(' ').first,
                textAlign: TextAlign.center,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: isDark ? AppColors.textPrimary : const Color(0xFF1E293B),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showMemberDialog({
    required BuildContext context,
    required String name,
    required String department,
    required String email,
    required String imageUrl,
    required bool isDark,
    bool isFounder = false,
  }) {
    final color = _deptColors[department] ?? const Color(0xFF1E88E5);

    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: isDark
                      ? const Color(0xFF1E293B).withValues(alpha: 0.95)
                      : Colors.white.withValues(alpha: 0.95),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: isDark ? AppColors.glassBorder : const Color(0xFFE2E8F0),
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 80,
                      height: 80,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: isFounder ? const Color(0xFFFFD700) : color.withValues(alpha: 0.4),
                          width: 3,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: (isFounder ? const Color(0xFFFFD700) : color).withValues(alpha: 0.3),
                            blurRadius: 16,
                          ),
                        ],
                      ),
                      child: ClipOval(
                        child: imageUrl.isNotEmpty
                            ? CachedNetworkImage(
                                imageUrl: imageUrl,
                                width: 80,
                                height: 80,
                                fit: BoxFit.cover,
                                placeholder: (context, url) {
                                  return Container(
                                    color: color.withValues(alpha: 0.15),
                                    child: Icon(Icons.person_rounded, size: 36, color: color),
                                  );
                                },
                                errorWidget: (context, url, error) {
                                  return Container(
                                    color: color.withValues(alpha: 0.15),
                                    child: Icon(Icons.person_rounded, size: 36, color: color),
                                  );
                                },
                              )
                            : Container(
                                color: isFounder
                                    ? const Color(0xFF1E88E5).withValues(alpha: 0.15)
                                    : color.withValues(alpha: 0.15),
                                child: Icon(
                                  Icons.person_rounded,
                                  size: 36,
                                  color: isFounder ? const Color(0xFF1E88E5) : color,
                                ),
                              ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      name,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                        color: isDark ? AppColors.textPrimary : const Color(0xFF1E293B),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: (isFounder ? const Color(0xFFFFD700) : color).withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        isFounder ? 'Founder & CEO' : department,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: isFounder ? const Color(0xFFF59E0B) : color,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0xFF0F172A) : const Color(0xFFF1F5F9),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.email_outlined,
                            size: 18,
                            color: isDark ? AppColors.textSecondary : const Color(0xFF64748B),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              email,
                              style: TextStyle(
                                fontSize: 13,
                                color: isDark ? AppColors.textSecondary : const Color(0xFF64748B),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 20),
                    GestureDetector(
                      onTap: () => Navigator.of(context).pop(),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: isFounder ? const Color(0xFF1E88E5) : color,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Center(
                          child: Text(
                            'Close',
                            style: TextStyle(
                              fontSize: 15,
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
            ),
          ),
        );
      },
    );
  }

  void _showFounderDialog({
    required BuildContext context,
    required bool isDark,
  }) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: Colors.transparent,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: isDark
                      ? const Color(0xFF1E293B).withValues(alpha: 0.95)
                      : Colors.white.withValues(alpha: 0.95),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: isDark ? AppColors.glassBorder : const Color(0xFFE2E8F0),
                  ),
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 90,
                      height: 90,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: const Color(0xFFFFD700), width: 3),
                        boxShadow: [
                          BoxShadow(
                            color: const Color(0xFFFFD700).withValues(alpha: 0.3),
                            blurRadius: 16,
                          ),
                        ],
                      ),
                      child: ClipOval(
                        child: Image.asset(
                          'assets/images/Salman Adeeb.jpg',
                          width: 90,
                          height: 90,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              color: const Color(0xFF1E88E5).withValues(alpha: 0.15),
                              child: const Icon(Icons.person_rounded, size: 40, color: Color(0xFF1E88E5)),
                            );
                          },
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Salman Adeeb Yasin',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: const Color(0xFF1E293B),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFD700).withValues(alpha: 0.15),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'Founder & CEO',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                          color: Color(0xFFF59E0B),
                        ),
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'CEO of Adeeb Technology Lab',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B),
                      ),
                    ),
                    const SizedBox(height: 16),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0xFF0F172A) : const Color(0xFFF1F5F9),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.email_outlined,
                            size: 18,
                            color: isDark ? AppColors.textSecondary : const Color(0xFF64748B),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'info.AdeebTechLab@gmail.com',
                              style: TextStyle(
                                fontSize: 13,
                                color: isDark ? AppColors.textSecondary : const Color(0xFF64748B),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 12),
                    _buildSocialLinks(isDark),
                    const SizedBox(height: 20),
                    GestureDetector(
                      onTap: () => Navigator.of(context).pop(),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        decoration: BoxDecoration(
                          color: const Color(0xFF1E88E5),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Center(
                          child: Text(
                            'Close',
                            style: TextStyle(
                              fontSize: 15,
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
            ),
          ),
        );
      },
    );
  }

  Widget _buildSocialLinks(bool isDark) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _buildSocialButton(
          iconPath: 'assets/icons/linkedin.png',
          color: const Color(0xFF0A66C2),
          url: 'https://linkedin.com/in/salmanadeeb2/',
          isDark: isDark,
        ),
        const SizedBox(width: 16),
        _buildSocialButton(
          iconPath: 'assets/icons/github.png',
          color: const Color(0xFF333333),
          url: 'https://github.com/AdeebTechLab',
          isDark: isDark,
        ),
      ],
    );
  }

  Widget _buildSocialButton({
    required String iconPath,
    required Color color,
    required String url,
    required bool isDark,
  }) {
    return GestureDetector(
      onTap: () => launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication),
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: color.withValues(alpha: isDark ? 0.2 : 0.1),
          border: Border.all(color: color.withValues(alpha: 0.3)),
        ),
        child: ClipOval(
          child: Image.asset(
            iconPath,
            width: 24,
            height: 24,
            fit: BoxFit.contain,
            errorBuilder: (context, error, stackTrace) {
              return Icon(Icons.link, size: 22, color: color);
            },
          ),
        ),
      ),
    );
  }
}
