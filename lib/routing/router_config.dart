import 'package:go_router/go_router.dart';
import 'package:soldier_assistant_application/routing/routes.dart';
import 'package:soldier_assistant_application/ui/home/widgets/dashboard_screen.dart';
import 'package:soldier_assistant_application/ui/login/widgets/login_screen.dart';

final GoRouter routerConfig = GoRouter(
  initialLocation: Routes.login.path,
  routes: <RouteBase>[
    GoRoute(
      path: Routes.login.path,
      builder: (context, state) => LoginScreen(),
    ),
    GoRoute(
      name: Routes.home.name,
      path: Routes.home.path,
      builder: (context, state) => DashboardScreen(),
    ),
  ],
);
