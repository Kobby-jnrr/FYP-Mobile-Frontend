import 'package:flutter/material.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';

class UserProfile {
  const UserProfile({
    required this.name,
    required this.email,
  });

  final String name;
  final String email;
}

class ProfileMenuItem {
  const ProfileMenuItem({
    required this.title,
    required this.icon,
    required this.iconColor,
    this.subtitle,
    this.iconBackgroundColor,
  });

  final String title;
  final String? subtitle;
  final PhosphorIconData icon;
  final Color iconColor;
  final Color? iconBackgroundColor;
}
