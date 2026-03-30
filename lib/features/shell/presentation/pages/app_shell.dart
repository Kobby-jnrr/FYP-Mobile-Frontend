import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_bottom_nav_bar.dart';
import '../../../../core/widgets/app_top_bar.dart';
import '../../../home/data/mock_home_data.dart';
import '../../../home/presentation/pages/home_page.dart';
import '../../../resources/presentation/pages/resources_page.dart';
import '../../../report/presentation/pages/report_page.dart';
import '../../../profile/presentation/pages/profile_page.dart';
import '../../../emergency/presentation/pages/emergency_page.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _currentIndex = 0;

  static const _notifications = <_AppNotification>[
    _AppNotification(
      title: 'Report in review',
      message: 'Your cyberbullying report was picked up by staff.',
      timeAgo: '12 mins ago',
      accentColor: AppColors.statusInReview,
    ),
    _AppNotification(
      title: 'Safety tip added',
      message: 'New guidance on blocking abusive contacts is available.',
      timeAgo: '1 hour ago',
      accentColor: AppColors.cardOrange,
    ),
    _AppNotification(
      title: 'Support follow-up',
      message: 'Counseling support slots are available this afternoon.',
      timeAgo: 'Today',
      accentColor: AppColors.cardTeal,
    ),
  ];

  // Tabs: 0=Home, 1=Resources, 2=Report, 3=Profile
  // Emergency is center button and opens as modal
  List<Widget> get _pages => [
    HomePage(
      onActionSelected: _handleHomeQuickAction,
      onViewAllReports: _openMyReports,
    ),
    const ResourcesPage(),
    const ReportPage(),
    const ProfilePage(),
  ];

  void _onTabTapped(int index) {
    setState(() => _currentIndex = index);
  }

  void _openMyReports() {
    context.push('/my-reports');
  }

  void _openSafetyTips() {
    context.push('/safety-tips');
  }

  void _handleHomeQuickAction(HomeQuickAction action) {
    switch (action) {
      case HomeQuickAction.myReports:
        _openMyReports();
        return;
      case HomeQuickAction.getSupport:
        _onEmergencyTapped();
        return;
      case HomeQuickAction.safetyTips:
        _openSafetyTips();
        return;
      case HomeQuickAction.resources:
        _onTabTapped(1);
        return;
    }
  }

  void _onEmergencyTapped() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => EmergencyPage(onQuickReportTap: _openQuickReportFlow),
    );
  }

  void _openQuickReportFlow() {
    Navigator.of(context).pop();
    _onTabTapped(2);
    _showFeedbackMessage('Quick report opened.');
  }

  void _showNotificationsSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) {
        return SafeArea(
          top: false,
          child: Container(
            decoration: const BoxDecoration(
              color: AppColors.cardBackground,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            ),
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(
                AppSpacing.pagePaddingH,
                AppSpacing.md,
                AppSpacing.pagePaddingH,
                AppSpacing.xl,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: AppColors.border,
                        borderRadius: AppRadius.borderRadiusRound,
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Row(
                    children: [
                      Expanded(
                        child: Text('Notifications', style: AppTextStyles.h2),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withValues(alpha: 0.08),
                          borderRadius: AppRadius.borderRadiusRound,
                        ),
                        child: Text(
                          '${_notifications.length} new',
                          style: AppTextStyles.labelMedium.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Updates about reports, support, and online safety.',
                    style: AppTextStyles.bodyMedium,
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  ..._notifications.map(
                    (notification) =>
                        _NotificationTile(notification: notification),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  TextButton(
                    onPressed: () {
                      Navigator.of(sheetContext).pop();
                      _showFeedbackMessage('All notifications reviewed.');
                    },
                    child: Text(
                      'Mark all as read',
                      style: AppTextStyles.labelLarge.copyWith(
                        color: AppColors.primary,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _showFeedbackMessage(String message) {
    final messenger = ScaffoldMessenger.of(context);
    messenger
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          behavior: SnackBarBehavior.floating,
          backgroundColor: AppColors.primary,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          AppTopBar(onNotificationsTap: _showNotificationsSheet),
          Expanded(
            child: IndexedStack(index: _currentIndex, children: _pages),
          ),
        ],
      ),
      bottomNavigationBar: AppBottomNavBar(
        currentIndex: _currentIndex,
        onTap: _onTabTapped,
        onEmergencyTap: _onEmergencyTapped,
      ),
    );
  }
}

class _NotificationTile extends StatelessWidget {
  const _NotificationTile({required this.notification});

  final _AppNotification notification;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.md),
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: BoxDecoration(
        color: AppColors.surfaceLight,
        borderRadius: AppRadius.borderRadiusLg,
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 12,
            height: 12,
            margin: const EdgeInsets.only(top: 4),
            decoration: BoxDecoration(
              color: notification.accentColor,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(notification.title, style: AppTextStyles.subtitle2),
                const SizedBox(height: 2),
                Text(notification.message, style: AppTextStyles.bodySmall),
              ],
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Text(notification.timeAgo, style: AppTextStyles.labelSmall),
        ],
      ),
    );
  }
}

class _AppNotification {
  const _AppNotification({
    required this.title,
    required this.message,
    required this.timeAgo,
    required this.accentColor,
  });

  final String title;
  final String message;
  final String timeAgo;
  final Color accentColor;
}
