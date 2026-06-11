class AppRoute {
  final String path;
  final String name;

  const AppRoute({required this.path, required this.name});
}

class Routes {
  static const login = AppRoute(path: '/login', name: 'login');
  static const home = AppRoute(path: '/', name: 'home');
}
