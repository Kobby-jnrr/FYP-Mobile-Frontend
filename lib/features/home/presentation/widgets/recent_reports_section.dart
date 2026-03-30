import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/section_header.dart';
import '../../data/mock_home_data.dart';

class RecentReportsSection extends StatelessWidget {
  const RecentReportsSection({super.key, this.onViewAll});

  final VoidCallback? onViewAll;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SectionHeader(
          title: 'Recent Reports',
          actionLabel: 'View All',
          onActionTap: onViewAll,
        ),
        const SizedBox(height: AppSpacing.md),
        ...mockRecentReports.map((report) => _RecentReportTile(report: report)),
      ],
    );
  }
}

class _RecentReportTile extends StatelessWidget {
  const _RecentReportTile({required this.report});

  final RecentReportData report;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: AppRadius.borderRadiusMd,
        border: Border.all(color: AppColors.divider),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: Row(
          children: [
            PhosphorIcon(report.icon, color: report.iconColor, size: 28),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(report.type, style: AppTextStyles.subtitle2),
                  const SizedBox(height: 2),
                  Text(report.summary, style: AppTextStyles.bodySmall),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(report.timeAgo, style: AppTextStyles.labelSmall),
                const SizedBox(height: 4),
                PhosphorIcon(
                  PhosphorIcons.warningCircle(PhosphorIconsStyle.fill),
                  color: report.badgeColor,
                  size: 20,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
