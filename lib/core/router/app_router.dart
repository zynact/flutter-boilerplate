import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';

import '../../providers/data_provider.dart';
import '../../screens/home/home_screen.dart';
import '../../screens/home/home_view_model.dart';
import '../../screens/login/login_screen.dart';
import '../../screens/splash/splash_screen.dart';
import '../../screens/splash/splash_view_model.dart';

class AppRouter {
  AppRouter(DataProvider dataProvider)
    : router = GoRouter(
        initialLocation: splash,
        refreshListenable: dataProvider,
        redirect: (context, state) {
          final path = state.matchedLocation;
          if (!dataProvider.isInitialized) {
            if (path == splash) return null;
            return Uri(
              path: splash,
              queryParameters: {'from': path},
            ).toString();
          }
          if (path == splash) {
            if (dataProvider.isAuthenticated) return home;
            final from = state.uri.queryParameters['from'];
            return from == home || from == login ? login : example;
          }
          if (path == home && !dataProvider.isAuthenticated) return login;
          if (dataProvider.isAuthenticated &&
              (path == login || path == example)) {
            return home;
          }
          return null;
        },
        routes: [
          GoRoute(
            path: splash,
            builder: (context, state) => ChangeNotifierProvider(
              create: (_) => SplashViewModel(dataProvider)..initialize(),
              child: const SplashScreen(),
            ),
          ),
          GoRoute(
            path: login,
            builder: (context, state) => const LoginScreen(),
          ),
          GoRoute(
            path: example,
            builder: (context, state) => ChangeNotifierProvider(
              create: (_) => HomeViewModel(dataProvider),
              child: const HomeScreen(),
            ),
          ),
          GoRoute(
            path: home,
            builder: (context, state) => ChangeNotifierProvider(
              create: (_) => HomeViewModel(dataProvider),
              child: const HomeScreen(),
            ),
          ),
        ],
      );

  static const splash = '/';
  static const login = '/login';
  static const home = '/home';
  static const example = '/example';

  final GoRouter router;
}
