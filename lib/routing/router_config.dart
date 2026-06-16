import 'package:go_router/go_router.dart';
import 'package:soldier_assistant_application/routing/routes.dart';
import 'package:soldier_assistant_application/ui/home/widgets/dashboard_screen.dart';
import 'package:soldier_assistant_application/ui/onboarding/widgets/login_screen.dart';
import 'package:soldier_assistant_application/ui/splash/widgets/splash_screen.dart';

final GoRouter routerConfig = GoRouter(
  initialLocation: Routes.onBoarding.path,
  routes: <RouteBase>[
    GoRoute(
      name: Routes.splash.name,
      path: Routes.splash.path,
      builder: (context, state) => SplashScreen(),
    ),
    GoRoute(
      name: Routes.onBoarding.name,
      path: Routes.onBoarding.path,
      builder: (context, state) => LoginScreen(),
    ),
    GoRoute(
      name: Routes.home.name,
      path: Routes.home.path,
      builder: (context, state) => DashboardScreen(),
    ),
  ],
);
