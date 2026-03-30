import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/constants/app_colors.dart';
import '../../domain/entities/emergency_action.dart';

class EmergencyActionTile extends StatelessWidget {
  const EmergencyActionTile({super.key, required this.action, this.onTap});

  final EmergencyAction action;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: AppRadius.borderRadiusLg,
        border: Border.all(color: AppColors.border),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap ?? () {},
          borderRadius: AppRadius.borderRadiusLg,
          child: IntrinsicHeight(
            child: Row(
              children: [
                // Gradient left accent
                Container(
                  width: 6,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: action.gradientColors,
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                    borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(16),
                      bottomLeft: Radius.circular(16),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: [
                                action.gradientColors.first.withValues(
                                  alpha: 0.15,
                                ),
                                action.gradientColors.last.withValues(
                                  alpha: 0.08,
                                ),
                              ],
                            ),
                            borderRadius: AppRadius.borderRadiusMd,
                          ),
                          child: PhosphorIcon(
                            action.icon,
                            color: action.gradientColors.first,
                            size: 22,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                action.title,
                                style: AppTextStyles.subtitle2,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                action.subtitle,
                                style: AppTextStyles.bodySmall,
                              ),
                            ],
                          ),
                        ),
                        PhosphorIcon(
                          PhosphorIcons.caretRight(PhosphorIconsStyle.bold),
                          color: AppColors.iconDefault,
                          size: 20,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
