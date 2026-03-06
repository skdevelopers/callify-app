import 'package:flutter/material.dart';
import 'dashboard_screen.dart';
import 'app_colors.dart';
class SetupAssistantScreen extends StatelessWidget {
  const SetupAssistantScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.setupBackground,
      body: Stack(
        children: [
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 720),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Set Up Your AI Assistant',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w600,
                          color: AppColors.setupTitle,
                        ),
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Help us understand your business so AI can answer calls perfectly',
                        style: TextStyle(
                          fontSize: 15,
                          color: AppColors.setupSubtitle,
                        ),
                      ),
                      const SizedBox(height: 26),

                      /// Options
                      Column(
                        children: [
                          SetupOptionCard(
                            icon: Icons.language,
                            iconBackground: AppColors.setupIconBlueBg,
                            iconColor: AppColors.setupIconBlue,
                            title: 'Import from Website',
                            description:
                                'Paste your website or social media links and AI will extract all information automatically',
                            primaryChipLabel: 'Recommended',
                            primaryChipColor: AppColors.setupChipBlue,
                            primaryChipTextColor: Colors.white,
                            secondaryChipLabel: 'Takes 30 seconds',
                            isHighlighted: true,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const DashboardScreen(),
                                ),
                              );
                            },
                          ),
                          const SizedBox(height: 18),
                          SetupOptionCard(
                            icon: Icons.work_outline,
                            iconBackground: AppColors.setupIconGreyBg,
                            iconColor: AppColors.setupIconGrey,
                            title: 'Enter Manually',
                            description:
                                'Fill out a form with your business details, services, and FAQs',
                            primaryChipLabel: '',
                            primaryChipColor: Colors.transparent,
                            primaryChipTextColor: Colors.transparent,
                            secondaryChipLabel: 'Takes 5–10 minutes',
                            isHighlighted: false,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const DashboardScreen(),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          /// Help icon bottom-right
          Positioned(
            right: 20,
            bottom: 24,
            child: Material(
              color: Colors.white.withValues(alpha: 0.9),
              shape: const CircleBorder(),
              elevation: 4,
              child: InkWell(
                customBorder: const CircleBorder(),
                onTap: () {},
                child: const Padding(
                  padding: EdgeInsets.all(10),
                  child: Icon(
                    Icons.help_outline,
                      color: AppColors.textMedium,
                    size: 22,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class SetupOptionCard extends StatefulWidget {
  final IconData icon;
  final Color iconBackground;
  final Color iconColor;
  final String title;
  final String description;
  final String primaryChipLabel;
  final Color primaryChipColor;
  final Color primaryChipTextColor;
  final String secondaryChipLabel;
  final bool isHighlighted;
  final VoidCallback? onTap;

  const SetupOptionCard({
    super.key,
    required this.icon,
    required this.iconBackground,
    required this.iconColor,
    required this.title,
    required this.description,
    required this.primaryChipLabel,
    required this.primaryChipColor,
    required this.primaryChipTextColor,
    required this.secondaryChipLabel,
    required this.isHighlighted,
    this.onTap,
  });

  @override
  State<SetupOptionCard> createState() => _SetupOptionCardState();
}

class _SetupOptionCardState extends State<SetupOptionCard> {
  @override
  Widget build(BuildContext context) {
    final bool showPrimaryChip = widget.primaryChipLabel.isNotEmpty;

    final borderColor =
        widget.isHighlighted ? AppColors.setupCardBorder : Colors.transparent;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: widget.onTap,
        borderRadius: BorderRadius.circular(22),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          curve: Curves.easeInOut,
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: borderColor,
              width: widget.isHighlighted ? 1.4 : 1,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.03),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: Stack(
            children: [
              Padding(
                // Reserve space so text never goes under chevron.
                padding: const EdgeInsets.only(right: 28),
                child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 44,
                    width: 44,
                    decoration: BoxDecoration(
                      color: widget.iconBackground,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Icon(widget.icon, color: widget.iconColor, size: 24),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          widget.title,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: AppColors.textDark,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          widget.description,
                          style: const TextStyle(
                            fontSize: 14,
                            color: AppColors.textMuted,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            if (showPrimaryChip)
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 6),
                                decoration: BoxDecoration(
                                  color: widget.primaryChipColor,
                                  borderRadius: BorderRadius.circular(999),
                                ),
                                child: Text(
                                  widget.primaryChipLabel,
                                  style: TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    color: widget.primaryChipTextColor,
                                  ),
                                ),
                              ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(
                                color: AppColors.chipGreyBg,
                                borderRadius: BorderRadius.circular(999),
                              ),
                              child: Text(
                                widget.secondaryChipLabel,
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: AppColors.textMuted,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              right: 0,
              top: 0,
              child: const Icon(
                Icons.chevron_right,
                color: Color(0xFF9CA3AF),
              ),
            ),
          ],
        ),
      ),
    ),
    );
  }
}

