import 'package:go_router/go_router.dart';
import '../features/shell/presentation/pages/app_shell.dart';
import '../features/my_reports/presentation/pages/my_reports_page.dart';
import '../features/safety_tips/presentation/pages/safety_tips_page.dart';

abstract final class AppRouter {
  static final router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(path: '/', builder: (context, state) => const AppShell()),
      GoRoute(
        path: '/my-reports',
        builder: (context, state) => const MyReportsPage(),
      ),
      GoRoute(
        path: '/safety-tips',
        builder: (context, state) => const SafetyTipsPage(),
      ),
    ],
  );
}
