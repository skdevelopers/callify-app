import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_bottom_nav.dart';
import 'dashboard_screen.dart';
import 'analytics_screen.dart';
import 'voice_settings_screen.dart';
import 'settings_screen.dart';

class CallsScreen extends StatelessWidget {
  const CallsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              _CallsHeader(),
              SizedBox(height: 16),
              _CallsListSection(),
              SizedBox(height: 24),
            ],
          ),
        ),
      ),
      bottomNavigationBar: AppBottomNav(
        selectedIndex: 1,
        onHomeTap: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const DashboardScreen()),
          );
        },
        onCallsTap: () {},
        onAnalyticsTap: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const AnalyticsScreen()),
          );
        },
        onVoiceTap: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const VoiceSettingsScreen()),
          );
        },
        onSettingsTap: () {
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => const SettingsScreen()),
          );
        },
      ),
    );
  }
}

class _CallsHeader extends StatelessWidget {
  const _CallsHeader();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.primaryPurple, AppColors.primaryPink],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Call History',
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            height: 40,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(999),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: const [
                Icon(Icons.search, color: Colors.white70, size: 20),
                SizedBox(width: 8),
                Text(
                  'Search calls...',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: const [
                _FilterChip(label: 'All Calls', selected: true),
                _FilterChip(label: 'AI Answered'),
                _FilterChip(label: 'You Answered'),
                _FilterChip(label: 'Leads'),
                _FilterChip(label: 'Support'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FilterChip extends StatelessWidget {
  final String label;
  final bool selected;

  const _FilterChip({required this.label, this.selected = false});

  @override
  Widget build(BuildContext context) {
    final Color activeColor = Colors.white;
    final Color inactiveColor = Colors.white.withValues(alpha: 0.3);

    return Container(
      margin: const EdgeInsets.only(right: 8),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: selected ? activeColor : Colors.transparent,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(
          color: selected ? Colors.transparent : inactiveColor,
        ),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: selected ? AppColors.primaryPurple : inactiveColor,
          fontSize: 13,
          fontWeight: FontWeight.w500,
        ),
      ),
    );
  }
}

class _CallsListSection extends StatelessWidget {
  const _CallsListSection();

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 16, 24, 0),
      child: Column(
        children: const [
          _CallListTile(
            name: 'John Smith',
            tagLabel: 'Lead',
            tagColor: Color(0xFF22C55E),
            phone: '+1 (555) 123-4567',
            date: 'Dec 7, 2025',
            time: '10:30 AM',
            duration: '2m 15s',
            handledBy: 'AI',
          ),
          SizedBox(height: 12),
          _CallListTile(
            name: 'Sarah Johnson',
            tagLabel: 'Support',
            tagColor: Color(0xFF3B82F6),
            phone: '+1 (555) 234-5678',
            date: 'Dec 7, 2025',
            time: '9:15 AM',
            duration: '1m 45s',
            handledBy: 'AI',
          ),
          SizedBox(height: 12),
          _CallListTile(
            name: 'Mike Davis',
            tagLabel: 'Inquiry',
            tagColor: Color(0xFF6366F1),
            phone: '+1 (555) 345-6789',
            date: 'Dec 6, 2025',
            time: '4:20 PM',
            duration: '1m 10s',
            handledBy: 'You',
          ),
        ],
      ),
    );
  }
}

class _CallListTile extends StatelessWidget {
  final String name;
  final String tagLabel;
  final Color tagColor;
  final String phone;
  final String date;
  final String time;
  final String duration;
  final String handledBy;

  const _CallListTile({
    required this.name,
    required this.tagLabel,
    required this.tagColor,
    required this.phone,
    required this.date,
    required this.time,
    required this.duration,
    required this.handledBy,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 14, 20, 14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(
                            name,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              color: Color(0xFF111827),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(
                              color: tagColor.withValues(alpha: 0.08),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              tagLabel,
                              style: TextStyle(
                                fontSize: 11,
                                color: tagColor,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Text(
                        phone,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Color(0xFF6B7280),
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.keyboard_arrow_down_rounded,
                  color: Color(0xFFD1D5DB),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              '$date   $time   $duration   $handledBy',
              style: const TextStyle(
                fontSize: 12,
                color: Color(0xFF9CA3AF),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

