import 'package:flutter/material.dart';
import 'app_colors.dart';

class AppBottomNav extends StatelessWidget {
  final int selectedIndex; // 0: Home, 1: Calls, 2: Analytics, 3: Voice, 4: Settings
  final VoidCallback onHomeTap;
  final VoidCallback onCallsTap;
  final VoidCallback onAnalyticsTap;
  final VoidCallback onVoiceTap;
  final VoidCallback onSettingsTap;

  const AppBottomNav({
    super.key,
    required this.selectedIndex,
    required this.onHomeTap,
    required this.onCallsTap,
    required this.onAnalyticsTap,
    required this.onVoiceTap,
    required this.onSettingsTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(
          top: BorderSide(color: Color(0xFFE5E7EB)),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          _BottomNavItem(
            icon: Icons.home_rounded,
            label: 'Home',
            selected: selectedIndex == 0,
            onTap: onHomeTap,
          ),
          _BottomNavItem(
            icon: Icons.call_outlined,
            label: 'Calls',
            selected: selectedIndex == 1,
            onTap: onCallsTap,
          ),
          _BottomNavItem(
            icon: Icons.bar_chart_outlined,
            label: 'Analytics',
            selected: selectedIndex == 2,
            onTap: onAnalyticsTap,
          ),
          _BottomNavItem(
            icon: Icons.mic_none_outlined,
            label: 'Voice',
            selected: selectedIndex == 3,
            onTap: onVoiceTap,
          ),
          _BottomNavItem(
            icon: Icons.settings_outlined,
            label: 'Settings',
            selected: selectedIndex == 4,
            onTap: onSettingsTap,
          ),
        ],
      ),
    );
  }
}

class _BottomNavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _BottomNavItem({
    required this.icon,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color =
        selected ? AppColors.bottomNavSelected : const Color(0xFF9CA3AF);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(24),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              decoration: BoxDecoration(
                color: selected
                    ? color.withValues(alpha: 0.12)
                    : Colors.transparent,
                shape: BoxShape.circle,
              ),
              padding: const EdgeInsets.all(8),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(height: 2),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                color: color,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

