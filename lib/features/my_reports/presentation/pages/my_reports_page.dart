import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/status_badge.dart';
import '../../data/mock_reports_data.dart';
import '../cubit/my_reports_cubit.dart';
import '../cubit/my_reports_state.dart';
import '../widgets/report_filter_chips.dart';
import '../widgets/report_list_tile.dart';

class MyReportsPage extends StatelessWidget {
  const MyReportsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => MyReportsCubit(),
      child: const _MyReportsBody(),
    );
  }
}

class _MyReportsBody extends StatelessWidget {
  const _MyReportsBody();

  static const double _headerContentHeight = 130.0;
  static const double _overlap = 24.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.cardBackground,
      body: BlocBuilder<MyReportsCubit, MyReportsState>(
        builder: (context, state) {
          final cubit = context.read<MyReportsCubit>();
          final filteredReports = state.selectedFilter == null
              ? mockReports
              : mockReports
                    .where((r) => r.status == state.selectedFilter)
                    .toList();

          final pendingCount = mockReports
              .where((r) => r.status == ReportStatus.pending)
              .length;
          final inReviewCount = mockReports
              .where((r) => r.status == ReportStatus.inReview)
              .length;
          final resolvedCount = mockReports
              .where((r) => r.status == ReportStatus.resolved)
              .length;

          final statusBarHeight = MediaQuery.of(context).viewPadding.top;
          final totalHeaderHeight = _headerContentHeight + statusBarHeight;

          return Column(
            children: [
              // --- Blue header area (extends behind status bar) ---
              Stack(
                children: [
                  Container(
                    width: double.infinity,
                    height: totalHeaderHeight,
                    color: AppColors.primary,
                  ),
                  // Header content on blue area
                  Positioned(
                    top: statusBarHeight,
                    left: 0,
                    right: 0,
                    child: Padding(
                      padding: const EdgeInsets.all(AppSpacing.pagePaddingH),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              GestureDetector(
                                onTap: () => Navigator.of(context).pop(),
                                child: PhosphorIcon(
                                  PhosphorIcons.arrowLeft(
                                    PhosphorIconsStyle.bold,
                                  ),
                                  size: 24,
                                  color: Colors.white,
                                ),
                              ),
                              const SizedBox(width: AppSpacing.md),
                              Text(
                                'My Reports',
                                style: AppTextStyles.h2.copyWith(
                                  color: Colors.white,
                                ),
                              ),
                              const Spacer(),
                              // Avatar with badge
                              Stack(
                                children: [
                                  CircleAvatar(
                                    radius: 20,
                                    backgroundColor: AppColors.primaryLight,
                                    child: PhosphorIcon(
                                      PhosphorIcons.user(
                                        PhosphorIconsStyle.fill,
                                      ),
                                      color: Colors.white,
                                      size: 22,
                                    ),
                                  ),
                                  Positioned(
                                    right: 0,
                                    top: 0,
                                    child: Container(
                                      width: 16,
                                      height: 16,
                                      decoration: BoxDecoration(
                                        color: AppColors.statusResolved,
                                        shape: BoxShape.circle,
                                        border: Border.all(
                                          color: Colors.white,
                                          width: 2,
                                        ),
                                      ),
                                      child: const Center(
                                        child: Text(
                                          '1',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 8,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.sm),
                          Text(
                            'View your submitted reports here.',
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: Colors.white.withValues(alpha: 0.85),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              // --- White rounded container with filter chips + report list ---
              Expanded(
                child: Transform.translate(
                  offset: const Offset(0, -_overlap),
                  child: Container(
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      color: AppColors.cardBackground,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(24),
                        topRight: Radius.circular(24),
                      ),
                    ),
                    child: Column(
                      children: [
                        // Filter chips
                        Padding(
                          padding: const EdgeInsets.only(
                            top: AppSpacing.xl,
                            bottom: AppSpacing.lg,
                          ),
                          child: ReportFilterChips(
                            selectedFilter: state.selectedFilter,
                            onFilterChanged: cubit.setFilter,
                            totalCount: mockReports.length,
                            pendingCount: pendingCount,
                            inReviewCount: inReviewCount,
                            resolvedCount: resolvedCount,
                          ),
                        ),
                        // Report list
                        Expanded(
                          child: ListView.builder(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.pagePaddingH,
                            ),
                            itemCount: filteredReports.length,
                            itemBuilder: (context, index) {
                              return ReportListTile(
                                report: filteredReports[index],
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
