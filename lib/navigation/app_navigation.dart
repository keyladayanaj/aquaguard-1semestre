import 'package:flutter/material.dart';
import '../ui/screens/splash_screen.dart';
import '../ui/screens/intro_screen.dart';
import '../ui/screens/login_screen.dart';
import '../ui/screens/dashboard_screen.dart';
import '../ui/screens/alerta_screen.dart';
import '../ui/screens/regiao_segura_screen.dart';
import '../model/regiao_risco.dart';
import 'app_routes.dart';

class AppNavigation {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.splash:
        return MaterialPageRoute(
          builder: (_) => const SplashScreen(),
        );

      case AppRoutes.intro:
        return MaterialPageRoute(
          builder: (_) => const IntroScreen(),
        );

      case AppRoutes.login:
        return MaterialPageRoute(
          builder: (_) => const LoginScreen(),
        );

      case AppRoutes.dashboard:
        final nomeUsuario = settings.arguments as String? ?? 'Usuário';
        return MaterialPageRoute(
          builder: (_) => DashboardScreen(nomeUsuario: nomeUsuario),
        );

      case AppRoutes.alerta:
        return MaterialPageRoute(
          builder: (_) => const AlertaScreen(),
        );

      case AppRoutes.regiaoSegura:
        final regiao = settings.arguments as RegiaoRisco?;
        return MaterialPageRoute(
          builder: (_) => RegiaoSeguraScreen(regiao: regiao),
        );

      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('Rota não encontrada')),
          ),
        );
    }
  }
}
