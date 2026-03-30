import 'package:flutter/material.dart';
import '../constants/app_colors.dart';
import '../constants/app_radius.dart';
import '../theme/app_text_styles.dart';

enum ReportStatus { pending, inReview, resolved }

extension ReportStatusX on ReportStatus {
  String get label {
    switch (this) {
      case ReportStatus.pending:
        return 'Pending';
      case ReportStatus.inReview:
        return 'In Review';
      case ReportStatus.resolved:
        return 'Resolved';
    }
  }

  Color get color {
    switch (this) {
      case ReportStatus.pending:
        return AppColors.statusPending;
      case ReportStatus.inReview:
        return AppColors.statusInReview;
      case ReportStatus.resolved:
        return AppColors.statusResolved;
    }
  }

  Color get backgroundColor {
    switch (this) {
      case ReportStatus.pending:
        return AppColors.statusPendingBg;
      case ReportStatus.inReview:
        return AppColors.statusInReviewBg;
      case ReportStatus.resolved:
        return AppColors.statusResolvedBg;
    }
  }
}

class StatusBadge extends StatelessWidget {
  const StatusBadge({
    super.key,
    required this.status,
  });

  final ReportStatus status;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: status.backgroundColor,
        borderRadius: AppRadius.borderRadiusRound,
      ),
      child: Text(
        status.label,
        style: AppTextStyles.labelMedium.copyWith(
          color: status.color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
