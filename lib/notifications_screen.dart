import 'package:flutter/material.dart';
import 'app_colors.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  bool _pushNotifications = true;
  bool _emailAlerts = true;
  bool _smsAlerts = false;
  
  bool _callSummaryNotifications = true;
  bool _missedCallAlerts = true;
  bool _urgentCallNotifications = true;
  bool _aiTaskReminders = true;
  
  bool _inAppOnly = true;
  bool _emailSummary = true;
  bool _smsSummary = false;
  bool _whatsAppSummary = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textDark),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Notifications & Alerts',
          style: TextStyle(
            color: AppColors.textDark,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 960),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Control how and when you receive notifications',
                    style: TextStyle(
                      fontSize: 15,
                      color: AppColors.textMedium,
                    ),
                  ),
                  const SizedBox(height: 32),
                  Row(
                    children: const [
                      Icon(Icons.notifications, color: AppColors.textDark, size: 20),
                      SizedBox(width: 8),
                      Text(
                        'Notification Channels',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textDark,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildToggleCard(
                    icon: Icons.notifications_active,
                    iconColor: AppColors.primaryBlue,
                    title: 'Push Notifications',
                    description: 'Receive push notifications on your device',
                    value: _pushNotifications,
                    onChanged: (value) {
                      setState(() {
                        _pushNotifications = value;
                      });
                    },
                  ),
                  const SizedBox(height: 12),
                  _buildToggleCard(
                    icon: Icons.email,
                    iconColor: const Color(0xFF10B981),
                    title: 'Email Alerts',
                    description: 'Receive important updates via email',
                    value: _emailAlerts,
                    onChanged: (value) {
                      setState(() {
                        _emailAlerts = value;
                      });
                    },
                  ),
                  const SizedBox(height: 12),
                  _buildToggleCard(
                    icon: Icons.sms,
                    iconColor: AppColors.primaryPurple,
                    title: 'SMS Alerts',
                    description: 'Receive urgent alerts via text message',
                    value: _smsAlerts,
                    onChanged: (value) {
                      setState(() {
                        _smsAlerts = value;
                      });
                    },
                  ),
                  const SizedBox(height: 32),
                  const Text(
                    'Notification Types',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildToggleCard(
                    title: 'Call Summary Notifications',
                    description: 'Get notified after each call with a summary',
                    value: _callSummaryNotifications,
                    onChanged: (value) {
                      setState(() {
                        _callSummaryNotifications = value;
                      });
                    },
                    showIcon: false,
                  ),
                  const SizedBox(height: 12),
                  _buildToggleCard(
                    title: 'Missed Call Alerts',
                    description: 'Get alerted when you miss a call',
                    value: _missedCallAlerts,
                    onChanged: (value) {
                      setState(() {
                        _missedCallAlerts = value;
                      });
                    },
                    showIcon: false,
                  ),
                  const SizedBox(height: 12),
                  _buildToggleCard(
                    title: 'Urgent Call Notifications',
                    description: 'Priority alerts for urgent or VIP calls',
                    value: _urgentCallNotifications,
                    onChanged: (value) {
                      setState(() {
                        _urgentCallNotifications = value;
                      });
                    },
                    showIcon: false,
                  ),
                  const SizedBox(height: 12),
                  _buildToggleCard(
                    title: 'AI Task Reminders',
                    description: 'Reminders for to-dos created by AI',
                    value: _aiTaskReminders,
                    onChanged: (value) {
                      setState(() {
                        _aiTaskReminders = value;
                      });
                    },
                    showIcon: false,
                  ),
                  const SizedBox(height: 32),
                  const Text(
                    'Summary Delivery',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textDark,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Choose how you want to receive call summaries',
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textMuted,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildToggleCard(
                    title: 'In App Only',
                    description: 'View summaries in the app dashboard',
                    value: _inAppOnly,
                    onChanged: (value) {
                      setState(() {
                        _inAppOnly = value;
                      });
                    },
                    showIcon: false,
                  ),
                  const SizedBox(height: 12),
                  _buildToggleCard(
                    title: 'Email',
                    description: 'Receive summaries via email',
                    value: _emailSummary,
                    onChanged: (value) {
                      setState(() {
                        _emailSummary = value;
                      });
                    },
                    showIcon: false,
                  ),
                  const SizedBox(height: 12),
                  _buildToggleCard(
                    title: 'SMS',
                    description: 'Get summaries via text message',
                    value: _smsSummary,
                    onChanged: (value) {
                      setState(() {
                        _smsSummary = value;
                      });
                    },
                    showIcon: false,
                  ),
                  const SizedBox(height: 12),
                  _buildToggleCard(
                    title: 'WhatsApp',
                    description: 'Receive summaries on WhatsApp',
                    value: _whatsAppSummary,
                    onChanged: (value) {
                      setState(() {
                        _whatsAppSummary = value;
                      });
                    },
                    showIcon: false,
                    badge: 'Coming Soon',
                  ),
                  const SizedBox(height: 32),
                  _buildSaveButton(),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildToggleCard({
    IconData? icon,
    Color? iconColor,
    required String title,
    required String description,
    required bool value,
    required ValueChanged<bool> onChanged,
    bool showIcon = true,
    String? badge,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.divider),
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          if (showIcon && icon != null) ...[
            Icon(icon, color: iconColor ?? AppColors.textMedium, size: 20),
            const SizedBox(width: 12),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: AppColors.textDark,
                        ),
                      ),
                    ),
                    if (badge != null) ...[
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primaryPurple,
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          badge,
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppColors.textMuted,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Transform.scale(
            scale: 0.9,
            child: Switch(
              value: value,
              onChanged: badge != null ? null : onChanged,
              activeColor: AppColors.primaryBlue,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSaveButton() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [AppColors.primaryBlue, AppColors.primaryPurple],
        ),
        borderRadius: BorderRadius.circular(999),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryPurple.withValues(alpha: 0.3),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ElevatedButton.icon(
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(999),
          ),
        ),
        onPressed: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Changes saved successfully.'),
              behavior: SnackBarBehavior.floating,
            ),
          );
          Navigator.pop(context);
        },
        icon: const Icon(Icons.save, color: Colors.white),
        label: const Text(
          'Save Changes',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w600,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}
