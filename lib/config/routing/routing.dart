import 'package:flutter/material.dart';

import '../../core/app_routes.dart';
import '../../features/auth_feature/screens/auth_screen.dart';

class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.initial:
        return MaterialPageRoute(builder: (_) => const Scaffold());

      case AppRoutes.auth:
        return MaterialPageRoute(builder: (_) => const AuthScreen());

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(child: Text('No route defined for ${settings.name}')),
          ),
        );
    }
  }
}