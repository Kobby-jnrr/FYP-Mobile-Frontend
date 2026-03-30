import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../../core/constants/app_colors.dart';

enum HomeQuickAction { myReports, getSupport, safetyTips, resources }

class ActionCardData {
  const ActionCardData({
    required this.title,
    required this.icon,
    required this.color,
    required this.action,
  });

  final String title;
  final PhosphorIconData icon;
  final Color color;
  final HomeQuickAction action;
}

class RecentReportData {
  const RecentReportData({
    required this.type,
    required this.summary,
    required this.timeAgo,
    required this.icon,
    required this.iconColor,
    required this.badgeColor,
  });

  final String type;
  final String summary;
  final String timeAgo;
  final PhosphorIconData icon;
  final Color iconColor;
  final Color badgeColor;
}

final List<ActionCardData> mockActionCards = [
  ActionCardData(
    title: 'My Reports',
    icon: PhosphorIcons.clipboardText(PhosphorIconsStyle.bold),
    color: AppColors.cardPurple,
    action: HomeQuickAction.myReports,
  ),
  ActionCardData(
    title: 'Get Support',
    icon: PhosphorIcons.heartbeat(PhosphorIconsStyle.bold),
    color: AppColors.cardTeal,
    action: HomeQuickAction.getSupport,
  ),
  ActionCardData(
    title: 'Safety Tips',
    icon: PhosphorIcons.shieldCheck(PhosphorIconsStyle.bold),
    color: AppColors.cardOrange,
    action: HomeQuickAction.safetyTips,
  ),
  ActionCardData(
    title: 'Resources',
    icon: PhosphorIcons.bookOpenText(PhosphorIconsStyle.bold),
    color: AppColors.cardBlue,
    action: HomeQuickAction.resources,
  ),
];

final List<RecentReportData> mockRecentReports = [
  RecentReportData(
    type: 'Cyberbullying',
    summary: 'Received threats online',
    timeAgo: '10 mins ago',
    icon: PhosphorIcons.smileyAngry(PhosphorIconsStyle.fill),
    iconColor: AppColors.accent,
    badgeColor: AppColors.accent,
  ),
  RecentReportData(
    type: 'Inappropriate Messages',
    summary: 'Harassing texts received',
    timeAgo: '1 day ago',
    icon: PhosphorIcons.chatCircleDots(PhosphorIconsStyle.fill),
    iconColor: AppColors.cardOrange,
    badgeColor: AppColors.cardOrange,
  ),
];
