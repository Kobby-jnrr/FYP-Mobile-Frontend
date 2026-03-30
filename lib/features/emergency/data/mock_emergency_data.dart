import 'package:phosphor_flutter/phosphor_flutter.dart';
import '../../../core/constants/app_colors.dart';
import '../domain/entities/emergency_action.dart';

final List<EmergencyAction> mockEmergencyActions = [
  EmergencyAction(
    title: 'Report Incident',
    subtitle: 'Report an incident immediately.',
    icon: PhosphorIcons.clipboardText(PhosphorIconsStyle.bold),
    gradientColors: [AppColors.gradientRedEnd, AppColors.gradientRedEnd],
  ),
  EmergencyAction(
    title: 'Call Counselor',
    subtitle: 'Talk to a school counselor.',
    icon: PhosphorIcons.headset(PhosphorIconsStyle.bold),
    gradientColors: [AppColors.gradientTealEnd, AppColors.gradientTealEnd],
  ),
  EmergencyAction(
    title: 'Text Helpline',
    subtitle: 'Get support via text message.',
    icon: PhosphorIcons.chatText(PhosphorIconsStyle.bold),
    gradientColors: [AppColors.gradientPurpleEnd, AppColors.gradientPurpleEnd],
  ),
];

final List<EmergencyContact> mockEmergencyContacts = [
  EmergencyContact(
    title: 'School Helpline',
    info: '1-800-123-4567',
    actionLabel: 'Call',
    icon: PhosphorIcons.phone(PhosphorIconsStyle.bold),
  ),
  EmergencyContact(
    title: 'Text Support',
    info: 'Text SUPPORT to 56789',
    actionLabel: 'Text',
    icon: PhosphorIcons.chatCircleDots(PhosphorIconsStyle.bold),
  ),
];

const List<TrustedContact> mockTrustedContacts = [
  TrustedContact(
    name: 'Mr. Roberts',
    role: 'Trusted Teacher',
    phone: '(555) 987-6543',
  ),
];
