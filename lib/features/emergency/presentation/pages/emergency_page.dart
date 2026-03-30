import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_radius.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/app_button.dart';
import '../../data/mock_emergency_data.dart';
import '../widgets/emergency_action_tile.dart';

class EmergencyPage extends StatelessWidget {
  const EmergencyPage({super.key, this.onQuickReportTap});

  static const double _headerHeight = 160.0;
  static const double _iconRadius = 40.0;

  final VoidCallback? onQuickReportTap;

  void _handleEmergencyActionTap(BuildContext context, String title) {
    switch (title) {
      case 'Report Incident':
        onQuickReportTap?.call();
        return;
      case 'Call Counselor':
        _showStatusMessage(context, 'Connecting you to a school counselor.');
        return;
      case 'Text Helpline':
        _showStatusMessage(context, 'Opening text support instructions.');
        return;
      default:
        _showStatusMessage(context, 'Support options are ready to use.');
        return;
    }
  }

  void _showStatusMessage(BuildContext context, String message) {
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
    return DraggableScrollableSheet(
      initialChildSize: 0.92,
      minChildSize: 0.5,
      maxChildSize: 0.95,
      builder: (context, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: AppColors.background,
            borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
          ),
          child: SingleChildScrollView(
            controller: scrollController,
            child: Stack(
              children: [
                // Red header background
                Container(
                  width: double.infinity,
                  height: _headerHeight + _iconRadius,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [AppColors.accent, AppColors.accentLight],
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                    ),
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(24),
                    ),
                  ),
                ),

                // White body container with rounded top
                Padding(
                  padding: EdgeInsets.only(top: _headerHeight),
                  child: Container(
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      color: AppColors.background,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(24),
                        topRight: Radius.circular(24),
                      ),
                    ),
                    padding: EdgeInsets.only(
                      left: AppSpacing.pagePaddingH,
                      right: AppSpacing.pagePaddingH,
                      top: _iconRadius + AppSpacing.xl,
                      bottom: AppSpacing.xxl,
                    ),
                    child: Column(
                      children: [
                        // Emergency action tiles
                        ...mockEmergencyActions.map(
                          (action) => EmergencyActionTile(
                            action: action,
                            onTap: () => _handleEmergencyActionTap(
                              context,
                              action.title,
                            ),
                          ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        // Contact rows
                        ...mockEmergencyContacts.map(
                          (contact) => _ContactRow(contact: contact),
                        ),
                        const SizedBox(height: AppSpacing.xl),
                        // Trusted contacts section
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            'Trusted Contacts',
                            style: AppTextStyles.subtitle1,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.md),
                        ...mockTrustedContacts.map(
                          (contact) => _TrustedContactTile(contact: contact),
                        ),
                        const SizedBox(height: AppSpacing.xl),
                        // Quick report button
                        AppButton(
                          label: 'Quick Report',
                          onPressed: () {
                            if (onQuickReportTap != null) {
                              onQuickReportTap!.call();
                              return;
                            }
                            _showStatusMessage(
                              context,
                              'Quick report is ready from the main report tab.',
                            );
                          },
                        ),
                        const SizedBox(height: AppSpacing.lg),
                      ],
                    ),
                  ),
                ),

                // Drag handle + header content on red area
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  height: _headerHeight,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.pagePaddingH,
                    ),
                    child: Column(
                      children: [
                        const SizedBox(height: AppSpacing.sm),
                        // Drag handle
                        Container(
                          width: 40,
                          height: 4,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.4),
                            borderRadius: AppRadius.borderRadiusRound,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.lg),
                        // Title + close button
                        Row(
                          children: [
                            const Spacer(),
                            Text(
                              'Emergency Help',
                              style: AppTextStyles.h2.copyWith(
                                color: Colors.white,
                              ),
                            ),
                            const Spacer(),
                            GestureDetector(
                              onTap: () => Navigator.of(context).pop(),
                              child: Container(
                                width: 32,
                                height: 32,
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.25),
                                  shape: BoxShape.circle,
                                ),
                                child: PhosphorIcon(
                                  PhosphorIcons.x(PhosphorIconsStyle.bold),
                                  size: 18,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          'Need help? Quickly report abuse or\nreach out for support.',
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: Colors.white.withValues(alpha: 0.9),
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                ),

                // Hand icon straddling red header and white body
                Positioned(
                  top: _headerHeight - _iconRadius,
                  left: 0,
                  right: 0,
                  child: Center(
                    child: Container(
                      width: _iconRadius * 2,
                      height: _iconRadius * 2,
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [AppColors.accentLight, AppColors.accent],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: AppColors.cardBackground,
                          width: 4,
                        ),
                      ),
                      child: PhosphorIcon(
                        PhosphorIcons.hand(PhosphorIconsStyle.fill),
                        color: Colors.white,
                        size: 36,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _ContactRow extends StatelessWidget {
  const _ContactRow({required this.contact});

  final dynamic contact;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.md,
      ),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: AppRadius.borderRadiusMd,
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          PhosphorIcon(
            contact.icon as PhosphorIconData,
            color: AppColors.primary,
            size: 22,
          ),
          const SizedBox(width: AppSpacing.md),
          Text(contact.title as String, style: AppTextStyles.subtitle2),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
            child: Text(
              contact.info as String,
              style: AppTextStyles.bodySmall.copyWith(color: AppColors.primary),
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: AppRadius.borderRadiusRound,
            ),
            child: Text(
              contact.actionLabel as String,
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
      ),
    );
  }
}

class _TrustedContactTile extends StatelessWidget {
  const _TrustedContactTile({required this.contact});

  final dynamic contact;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: AppSpacing.sm),
      padding: const EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: AppRadius.borderRadiusMd,
        border: Border.all(color: AppColors.border),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: AppColors.primary,
            child: PhosphorIcon(
              PhosphorIcons.user(PhosphorIconsStyle.fill),
              color: Colors.white,
              size: 22,
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(contact.name as String, style: AppTextStyles.subtitle2),
                const SizedBox(height: 2),
                Text(contact.role as String, style: AppTextStyles.bodySmall),
              ],
            ),
          ),
          Text(
            contact.phone as String,
            style: AppTextStyles.bodySmall.copyWith(
              color: AppColors.textPrimary,
            ),
          ),
          const SizedBox(width: AppSpacing.sm),
          PhosphorIcon(
            PhosphorIcons.phone(PhosphorIconsStyle.fill),
            color: AppColors.primary,
            size: 20,
          ),
        ],
      ),
    );
  }
}
