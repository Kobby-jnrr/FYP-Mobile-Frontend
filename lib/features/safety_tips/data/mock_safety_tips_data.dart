import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../../core/constants/app_colors.dart';

class SafetyTipItem {
  const SafetyTipItem({
    required this.title,
    required this.description,
    required this.icon,
    required this.iconColor,
  });

  final String title;
  final String description;
  final PhosphorIconData icon;
  final Color iconColor;
}

class SafetyStepItem {
  const SafetyStepItem({
    required this.step,
    required this.title,
    required this.description,
  });

  final String step;
  final String title;
  final String description;
}

final List<SafetyTipItem> mockSafetyTips = [
  SafetyTipItem(
    title: 'Protect your accounts',
    description:
        'Use strong passwords and turn on two-factor authentication where possible.',
    icon: PhosphorIcons.password(PhosphorIconsStyle.bold),
    iconColor: AppColors.primary,
  ),
  SafetyTipItem(
    title: 'Think before sharing',
    description:
        'Keep your location, school details, and private photos visible only to trusted people.',
    icon: PhosphorIcons.lockKey(PhosphorIconsStyle.bold),
    iconColor: AppColors.cardTeal,
  ),
  SafetyTipItem(
    title: 'Block and report early',
    description:
        'If someone is abusive or threatening, block them quickly and use the in-app report tools.',
    icon: PhosphorIcons.shieldWarning(PhosphorIconsStyle.bold),
    iconColor: AppColors.cardOrange,
  ),
];

final List<SafetyStepItem> mockSafetySteps = [
  SafetyStepItem(
    step: '1',
    title: 'Save the evidence',
    description:
        'Take screenshots, keep usernames, and note the time before messages disappear.',
  ),
  SafetyStepItem(
    step: '2',
    title: 'Tell a trusted adult',
    description:
        'Speak to a parent, teacher, counselor, or school leader as soon as possible.',
  ),
  SafetyStepItem(
    step: '3',
    title: 'Use the report tools',
    description:
        'Submit a report in the app so the issue can be tracked and acted on properly.',
  ),
];

const List<String> mockSafetyChecklist = [
  'Review your privacy settings every week.',
  'Avoid replying to abusive or manipulative messages.',
  'Only accept follow requests from people you know.',
  'Ask for help immediately if a situation feels unsafe.',
];
