import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/resource_item.dart';

class ResourceCard extends StatelessWidget {
  const ResourceCard({super.key, required this.item, this.onTap});

  final ResourceItem item;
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
                // Gradient left accent bar
                Container(
                  width: 6,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: item.gradientColors,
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
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    item.gradientColors.first.withValues(
                                      alpha: 0.15,
                                    ),
                                    item.gradientColors.last.withValues(
                                      alpha: 0.08,
                                    ),
                                  ],
                                ),
                                borderRadius: AppRadius.borderRadiusMd,
                              ),
                              child: PhosphorIcon(
                                item.icon,
                                color: item.gradientColors.first,
                                size: 22,
                              ),
                            ),
                            const SizedBox(width: AppSpacing.md),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.title,
                                    style: AppTextStyles.subtitle2,
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    item.subtitle,
                                    style: AppTextStyles.bodySmall,
                                  ),
                                ],
                              ),
                            ),
                            if (item.phoneNumber == null)
                              PhosphorIcon(
                                PhosphorIcons.caretRight(
                                  PhosphorIconsStyle.bold,
                                ),
                                color: AppColors.iconDefault,
                                size: 20,
                              ),
                          ],
                        ),
                        if (item.phoneNumber != null) ...[
                          const SizedBox(height: AppSpacing.md),
                          _ContactRow(
                            label: 'National',
                            value: item.phoneNumber!,
                            actionLabel: 'Call',
                            actionColor: AppColors.primary,
                          ),
                          if (item.textInfo != null) ...[
                            const SizedBox(height: AppSpacing.sm),
                            _ContactRow(
                              label: 'Text Support',
                              value: item.textInfo!,
                              actionLabel: 'Text',
                              actionColor: AppColors.primary,
                            ),
                          ],
                        ],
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

class _ContactRow extends StatelessWidget {
  const _ContactRow({
    required this.label,
    required this.value,
    required this.actionLabel,
    required this.actionColor,
  });

  final String label;
  final String value;
  final String actionLabel;
  final Color actionColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const SizedBox(width: 52),
        Text(label, style: AppTextStyles.labelMedium),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Text(
            value,
            style: AppTextStyles.bodySmall.copyWith(color: AppColors.primary),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: actionColor,
            borderRadius: AppRadius.borderRadiusRound,
          ),
          child: Text(
            actionLabel,
            style: AppTextStyles.labelSmall.copyWith(color: Colors.white),
          ),
        ),
        const SizedBox(width: AppSpacing.xs),
        PhosphorIcon(
          PhosphorIcons.caretRight(PhosphorIconsStyle.bold),
          color: AppColors.iconDefault,
          size: 16,
        ),
      ],
    );
  }
}
