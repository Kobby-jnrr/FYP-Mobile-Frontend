import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class EmergencyAction {
  const EmergencyAction({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.gradientColors,
  });

  final String title;
  final String subtitle;
  final PhosphorIconData icon;
  final List<Color> gradientColors;
}

class EmergencyContact {
  const EmergencyContact({
    required this.title,
    required this.info,
    required this.actionLabel,
    required this.icon,
  });

  final String title;
  final String info;
  final String actionLabel;
  final PhosphorIconData icon;
}

class TrustedContact {
  const TrustedContact({
    required this.name,
    required this.role,
    required this.phone,
  });

  final String name;
  final String role;
  final String phone;
}
