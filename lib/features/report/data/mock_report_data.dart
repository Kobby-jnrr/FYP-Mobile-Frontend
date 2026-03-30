import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../domain/entities/abuse_type.dart';

final List<AbuseType> mockAbuseTypes = [
  AbuseType(
    label: 'Cyberbullying',
    icon: PhosphorIcons.smileyAngry(PhosphorIconsStyle.fill),
  ),
  AbuseType(
    label: 'Online Harassment',
    icon: PhosphorIcons.chatCircleDots(PhosphorIconsStyle.fill),
  ),
  AbuseType(
    label: 'Threats',
    icon: PhosphorIcons.warningCircle(PhosphorIconsStyle.fill),
  ),
  AbuseType(
    label: 'Inappropriate Content',
    icon: PhosphorIcons.prohibit(PhosphorIconsStyle.fill),
  ),
  AbuseType(
    label: 'Other',
    icon: PhosphorIcons.dotsThree(PhosphorIconsStyle.bold),
  ),
];
