import 'package:flutter/material.dart';
import '../core/theme/app_theme.dart';
import 'app_router.dart';

class StudentSafetyApp extends StatelessWidget {
  const StudentSafetyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Student Safety',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      routerConfig: AppRouter.router,
    );
  }
}
