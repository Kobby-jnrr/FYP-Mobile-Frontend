import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../../../core/widgets/status_badge.dart';

class Report {
  const Report({
    required this.type,
    required this.date,
    required this.summary,
    required this.status,
    required this.icon,
    required this.iconColor,
    this.fileName,
    this.fileIcon,
  });

  final String type;
  final String date;
  final String summary;
  final ReportStatus status;
  final PhosphorIconData icon;
  final Color iconColor;
  final String? fileName;
  final PhosphorIconData? fileIcon;
}
