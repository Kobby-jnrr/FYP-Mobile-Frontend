import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../../core/constants/app_colors.dart';
import '../domain/entities/resource_item.dart';

final List<ResourceItem> mockResources = [
  ResourceItem(
    title: 'Online Safety Tips',
    subtitle: 'Learn how to protect yourself from online abuse.',
    icon: PhosphorIcons.lightbulb(PhosphorIconsStyle.bold),
    gradientColors: [AppColors.gradientBlueEnd, AppColors.gradientBlueEnd],
  ),
  ResourceItem(
    title: 'School Policies',
    subtitle: "Understand your school's policies on bullying and abuse.",
    icon: PhosphorIcons.clipboardText(PhosphorIconsStyle.bold),
    gradientColors: [AppColors.gradientOrangeEnd, AppColors.gradientOrangeEnd],
  ),
  ResourceItem(
    title: 'Counseling Service',
    subtitle: 'Contact school counselors for help and support.',
    icon: PhosphorIcons.chats(PhosphorIconsStyle.bold),
    gradientColors: [AppColors.gradientTealEnd, AppColors.gradientTealEnd],
  ),
  ResourceItem(
    title: 'Helplines & Hotlines',
    subtitle: 'Access emergency helplines and supportive hotlines.',
    icon: PhosphorIcons.phone(PhosphorIconsStyle.bold),
    gradientColors: [AppColors.gradientBlueEnd, AppColors.gradientBlueEnd],
    phoneNumber: '1-800-123-567',
    textInfo: 'Text SUPPORT to 56789',
  ),
];

final List<ArticleItem> mockArticles = [
  ArticleItem(
    title: 'Recognizing Digital Abuse',
    description:
        'Learn how to identify signs of digital harassment, bullying, and abuse.',
    icon: PhosphorIcons.magnifyingGlass(PhosphorIconsStyle.bold),
    iconColor: AppColors.cardOrange,
  ),
  ArticleItem(
    title: 'Steps to Report Abuse',
    description:
        'A guide on how to report digital abuse safely and effectively.',
    icon: PhosphorIcons.warningCircle(PhosphorIconsStyle.fill),
    iconColor: AppColors.accent,
  ),
];
