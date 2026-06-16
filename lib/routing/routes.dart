class AppRoute {
  final String path;
  final String name;

  const AppRoute({required this.path, required this.name});
}

class Routes {
  static const splash = AppRoute(path: '/splash', name: 'splash');
  static const onBoarding = AppRoute(path: '/on-boarding', name: 'onboarding');
  static const home = AppRoute(path: '/', name: 'home');
}
