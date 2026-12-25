import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';

/// Custom bottom navigation bar with 4 items
/// Active item shown in orange, inactive in grey
class HomeBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const HomeBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Container(
      margin: EdgeInsets.fromLTRB(16, 0, 16, MediaQuery.of(context).viewPadding.bottom + 8),
      height: 56,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF222D38) : Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: isDark
              ? const Color(0x20FFFFFF)
              : const Color(0x15000000),
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: isDark
                ? Colors.black.withValues(alpha: 0.3)
                : Colors.black.withValues(alpha: 0.08),
            blurRadius: 12,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _NavItem(
            icon: Icons.home_outlined,
            activeIcon: Icons.home_rounded,
            label: 'Home',
            isSelected: currentIndex == 0,
            onTap: () => onTap(0),
            isDark: isDark,
          ),
          _NavItem(
            icon: Icons.public_outlined,
            activeIcon: Icons.public_rounded,
            label: 'Portals',
            isSelected: currentIndex == 1,
            onTap: () => onTap(1),
            isDark: isDark,
          ),
          _NavItem(
            icon: Icons.download_outlined,
            activeIcon: Icons.download_rounded,
            label: 'Downloads',
            isSelected: currentIndex == 2,
            onTap: () => onTap(2),
            isDark: isDark,
          ),
          _NavItem(
            icon: Icons.business_outlined,
            activeIcon: Icons.business_rounded,
            label: 'About',
            isSelected: currentIndex == 3,
            onTap: () => onTap(3),
            isDark: isDark,
          ),
        ],
      ),
    );
  }
}

/// Individual nav item with icon and label
class _NavItem extends StatelessWidget {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final bool isDark;

  const _NavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.isSelected,
    required this.onTap,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 64,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              isSelected ? activeIcon : icon,
              size: 20,
              color: isSelected
                  ? AppColors.primary
                  : (isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B)),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: 10,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                color: isSelected
                    ? AppColors.primary
                    : (isDark ? const Color(0xFF94A3B8) : const Color(0xFF64748B)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
