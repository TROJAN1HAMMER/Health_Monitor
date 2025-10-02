import 'package:flutter/material.dart';
import '../pages/home/home_page.dart';
import '../pages/auth/login_page.dart';
import '../pages/auth/signup_page.dart';
import '../pages/ecg/graph_page.dart';
import '../pages/profile/profile_page.dart';
import '../pages/ecg/live_monitor_page.dart';
import '../pages/reports/reports_page.dart';
import '../pages/settings/settings_page.dart';

class AppRoutes {
  static const String home = '/';
  static const String login = '/login';
  static const String signup = '/signup';
  
  static const String ecgGraph = '/ecg-graph';
  static const String profile = '/profile';
  static const String live = '/live-monitoring';
  static const String reports = '/reports';
  static const String settings = '/settings';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.home:
        return MaterialPageRoute(builder: (_) => const HomePage());
      case AppRoutes.login:
        return MaterialPageRoute(builder: (_) => const LoginPage());
      case AppRoutes.signup:
        return MaterialPageRoute(builder: (_) => const SignupPage());
      case AppRoutes.ecgGraph:
        return MaterialPageRoute(builder: (_) => const GraphPage());
      case AppRoutes.profile:
        return MaterialPageRoute(builder: (_) => const ProfilePage());
      case AppRoutes.live:
        return MaterialPageRoute(builder: (_) => const LiveMonitoringPage());
      case AppRoutes.reports:
        return MaterialPageRoute(builder: (_) => const ReportsPage());
      case AppRoutes.settings:
        return MaterialPageRoute(builder: (_) => const SettingsPage());
      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('404: Page Not Found')),
          ),
        );
    }
  }
}
