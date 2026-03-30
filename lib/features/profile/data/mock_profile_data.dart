import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../../core/constants/app_colors.dart';
import '../domain/entities/user_profile.dart';

const mockUserProfile = UserProfile(
  name: 'Alex Johnson',
  email: 'alex.johnson@email.com',
);

final List<ProfileMenuItem> mockProfileMenuItems = [
  ProfileMenuItem(
    title: 'My Reports',
    subtitle: '5 Active Reports',
    icon: PhosphorIcons.clipboardText(PhosphorIconsStyle.bold),
    iconColor: AppColors.cardPurple,
    iconBackgroundColor: AppColors.cardPurple.withValues(alpha: 0.12),
  ),
  ProfileMenuItem(
    title: 'Notifications',
    subtitle: '3 New Alerts',
    icon: PhosphorIcons.bell(PhosphorIconsStyle.bold),
    iconColor: AppColors.cardOrange,
    iconBackgroundColor: AppColors.cardOrange.withValues(alpha: 0.12),
  ),
  ProfileMenuItem(
    title: 'Privacy Settings',
    subtitle: 'Manage account privacy',
    icon: PhosphorIcons.shieldCheck(PhosphorIconsStyle.bold),
    iconColor: AppColors.cardTeal,
    iconBackgroundColor: AppColors.cardTeal.withValues(alpha: 0.12),
  ),
  ProfileMenuItem(
    title: 'Support & Contact',
    subtitle: 'Reach out for help and support',
    icon: PhosphorIcons.headset(PhosphorIconsStyle.bold),
    iconColor: AppColors.primary,
    iconBackgroundColor: AppColors.primary.withValues(alpha: 0.12),
  ),
  ProfileMenuItem(
    title: 'About & FAQ',
    icon: PhosphorIcons.info(PhosphorIconsStyle.bold),
    iconColor: AppColors.primaryLight,
    iconBackgroundColor: AppColors.primaryLight.withValues(alpha: 0.12),
  ),
  ProfileMenuItem(
    title: 'Log Out',
    icon: PhosphorIcons.signOut(PhosphorIconsStyle.bold),
    iconColor: AppColors.accent,
    iconBackgroundColor: AppColors.accent.withValues(alpha: 0.12),
  ),
];
