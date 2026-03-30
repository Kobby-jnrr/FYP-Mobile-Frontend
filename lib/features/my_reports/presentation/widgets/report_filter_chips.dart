import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/widgets/app_chip.dart';
import '../../../../core/widgets/status_badge.dart';

class ReportFilterChips extends StatelessWidget {
  const ReportFilterChips({
    super.key,
    required this.selectedFilter,
    required this.onFilterChanged,
    required this.totalCount,
    required this.pendingCount,
    required this.inReviewCount,
    required this.resolvedCount,
  });

  final ReportStatus? selectedFilter;
  final ValueChanged<ReportStatus?> onFilterChanged;
  final int totalCount;
  final int pendingCount;
  final int inReviewCount;
  final int resolvedCount;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          AppChip(
            label: 'All',
            isSelected: selectedFilter == null,
            onTap: () => onFilterChanged(null),
            selectedColor: AppColors.cardOrange,
            count: totalCount,
          ),
          const SizedBox(width: AppSpacing.sm),
          AppChip(
            label: 'Pending',
            isSelected: selectedFilter == ReportStatus.pending,
            onTap: () => onFilterChanged(ReportStatus.pending),
            count: pendingCount,
          ),
          const SizedBox(width: AppSpacing.sm),
          AppChip(
            label: 'In Review',
            isSelected: selectedFilter == ReportStatus.inReview,
            onTap: () => onFilterChanged(ReportStatus.inReview),
            count: inReviewCount,
          ),
          const SizedBox(width: AppSpacing.sm),
          AppChip(
            label: 'Resolved',
            isSelected: selectedFilter == ReportStatus.resolved,
            onTap: () => onFilterChanged(ReportStatus.resolved),
            count: resolvedCount,
          ),
        ],
      ),
    );
  }
}
