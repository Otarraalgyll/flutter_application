import 'package:material_ui/material_ui.dart';

import '../../models/club_model.dart';
import '../../screens/auth/login_screen.dart';
import '../../screens/auth/register_screen.dart';
import '../../screens/clubs/club_details_screen.dart';
import '../../screens/dashboard/dashboard_screen.dart';

class AppRouter {
  static const String login = '/';
  static const String register = '/register';
  static const String dashboard = '/dashboard';
  static const String clubDetails = '/club-details';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case login:
        return MaterialPageRoute(builder: (_) => const LoginScreen());
      case register:
        return MaterialPageRoute(builder: (_) => const RegisterScreen());
      case dashboard:
        final arguments = settings.arguments;
        final name = arguments is Map ? arguments['name'] : arguments;
        final showWelcome =
            arguments is Map && arguments['showWelcome'] == true;
        return MaterialPageRoute(
          builder: (_) => DashboardScreen(
            initialName: name is String ? name : null,
            showWelcome: showWelcome,
          ),
        );
      case clubDetails:
        final club = settings.arguments;
        if (club is ClubModel) {
          return MaterialPageRoute(
            builder: (_) => ClubDetailsScreen(club: club),
          );
        }
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('Club details are unavailable.')),
          ),
        );
      default:
        return MaterialPageRoute(
          builder: (_) => const Scaffold(
            body: Center(child: Text('Error: Route not found')),
          ),
        );
    }
  }
}
