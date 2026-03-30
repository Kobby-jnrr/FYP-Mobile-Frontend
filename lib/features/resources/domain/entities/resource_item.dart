import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class ResourceItem {
  const ResourceItem({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.gradientColors,
    this.phoneNumber,
    this.textInfo,
  });

  final String title;
  final String subtitle;
  final PhosphorIconData icon;
  final List<Color> gradientColors;
  final String? phoneNumber;
  final String? textInfo;
}

class ArticleItem {
  const ArticleItem({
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
