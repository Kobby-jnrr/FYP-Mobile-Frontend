import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../data/mock_home_data.dart';
import '../widgets/action_cards_grid.dart';
import '../widgets/recent_reports_section.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, this.onActionSelected, this.onViewAllReports});

  static const double _heroHeight = 160.0;
  static const double _overlap = 24.0;

  final ValueChanged<HomeQuickAction>? onActionSelected;
  final VoidCallback? onViewAllReports;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: double.infinity,
      color: AppColors.background,
      child: SingleChildScrollView(
        child: Column(
          children: [
            // --- Hero image with text overlay ---
            SizedBox(
              width: double.infinity,
              height: _heroHeight,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset('assets/images/home_hero.jpg', fit: BoxFit.cover),
                  // Gradient overlay
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.centerLeft,
                        end: Alignment.centerRight,
                        colors: [
                          AppColors.primaryDark.withValues(alpha: 0.85),
                          AppColors.primaryDark.withValues(alpha: 0.35),
                        ],
                      ),
                    ),
                  ),
                  // Title text
                  Positioned(
                    left: AppSpacing.pagePaddingH,
                    bottom: _overlap + AppSpacing.lg,
                    right: AppSpacing.pagePaddingH,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Report Digital Abuse',
                          style: AppTextStyles.h1.copyWith(color: Colors.white),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          'Your voice matters. Speak up and get help.',
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: Colors.white.withValues(alpha: 0.85),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            Transform.translate(
              offset: const Offset(0, -_overlap),
              child: Container(
                width: double.infinity,
                constraints: BoxConstraints(
                  minHeight: MediaQuery.of(context).size.height * 0.6,
                ),
                decoration: const BoxDecoration(
                  color: AppColors.background,
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(24),
                    topRight: Radius.circular(24),
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.only(
                    left: AppSpacing.pagePaddingH,
                    right: AppSpacing.pagePaddingH,
                    top: AppSpacing.pagePaddingH,
                    bottom: AppSpacing.xxl,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Action cards grid
                      ActionCardsGrid(onCardTap: onActionSelected),
                      const SizedBox(height: AppSpacing.xxl),
                      // Recent reports
                      RecentReportsSection(onViewAll: onViewAllReports),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
