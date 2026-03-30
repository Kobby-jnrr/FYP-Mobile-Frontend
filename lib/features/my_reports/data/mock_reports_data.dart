import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/widgets/status_badge.dart';
import '../domain/entities/report.dart';

final List<Report> mockReports = [
  Report(
    type: 'Cyberbullying',
    date: 'April 22, 2024, 08:45 PM',
    summary: 'Someone is harassing me in a group chat and spreading rumors.',
    status: ReportStatus.pending,
    icon: PhosphorIcons.smileyAngry(PhosphorIconsStyle.fill),
    iconColor: AppColors.accent,
    fileName: 'screenshot.png',
    fileIcon: PhosphorIcons.image(PhosphorIconsStyle.bold),
  ),
  Report(
    type: 'Online Harassment',
    date: 'April 18, 2024, 6:14 PM',
    summary: 'I received threatening messages online.',
    status: ReportStatus.inReview,
    icon: PhosphorIcons.chatCircleDots(PhosphorIconsStyle.fill),
    iconColor: AppColors.cardOrange,
    fileName: 'video.mp4',
    fileIcon: PhosphorIcons.playCircle(PhosphorIconsStyle.bold),
  ),
  Report(
    type: 'Threats',
    date: 'April 10, 2024, 9:35 AM',
    summary: 'Someone is threatening me via text messages.',
    status: ReportStatus.resolved,
    icon: PhosphorIcons.warningCircle(PhosphorIconsStyle.fill),
    iconColor: AppColors.accent,
    fileName: 'audio_clip.mp3',
    fileIcon: PhosphorIcons.musicNote(PhosphorIconsStyle.bold),
  ),
  Report(
    type: 'Other',
    date: 'April 10, 2024, 9:35 AM',
    summary: 'Other incident report.',
    status: ReportStatus.resolved,
    icon: PhosphorIcons.dotsThree(PhosphorIconsStyle.bold),
    iconColor: AppColors.textSecondary,
    fileName: 'video.mp4',
    fileIcon: PhosphorIcons.playCircle(PhosphorIconsStyle.bold),
  ),
  Report(
    type: 'Inappropriate Content',
    date: 'April 5, 2024, 11:20 AM',
    summary: 'Received inappropriate content online.',
    status: ReportStatus.resolved,
    icon: PhosphorIcons.prohibit(PhosphorIconsStyle.fill),
    iconColor: AppColors.accent,
  ),
];
