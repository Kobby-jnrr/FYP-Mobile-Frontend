import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../data/mock_report_data.dart';

class AbuseTypeSelector extends StatelessWidget {
  const AbuseTypeSelector({
    super.key,
    required this.selectedType,
    required this.onSelected,
  });

  final String? selectedType;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: AppSpacing.sm,
      runSpacing: AppSpacing.sm,
      children: mockAbuseTypes.map((type) {
        final isSelected = selectedType == type.label;
        return GestureDetector(
          onTap: () => onSelected(type.label),
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: AppSpacing.sm,
            ),
            decoration: BoxDecoration(
              color: isSelected ? AppColors.chipSelected : AppColors.surface,
              borderRadius: AppRadius.borderRadiusRound,
              border: isSelected
                  ? null
                  : Border.all(color: AppColors.border, width: 1),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                PhosphorIcon(
                  type.icon,
                  size: 18,
                  color: isSelected ? Colors.white : AppColors.cardOrange,
                ),
                const SizedBox(width: AppSpacing.xs),
                Text(
                  type.label,
                  style: AppTextStyles.labelLarge.copyWith(
                    color: isSelected ? Colors.white : AppColors.textPrimary,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}
