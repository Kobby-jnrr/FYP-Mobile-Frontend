import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';

class AnonymousToggle extends StatelessWidget {
  const AnonymousToggle({
    super.key,
    required this.isAnonymous,
    required this.onChanged,
  });

  final bool isAnonymous;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Submit Anonymously', style: AppTextStyles.subtitle2),
              const SizedBox(height: 2),
              Text(
                'Your identity will be kept private.',
                style: AppTextStyles.bodySmall,
              ),
            ],
          ),
        ),
        const SizedBox(width: AppSpacing.md),
        Switch(
          value: isAnonymous,
          onChanged: onChanged,
          activeTrackColor: AppColors.toggleActive,
          activeThumbColor: Colors.white,
        ),
      ],
    );
  }
}
