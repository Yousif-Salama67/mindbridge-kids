import 'package:material_ui/material_ui.dart';
import 'package:mindbridge/constants/strings.dart';
import 'package:mindbridge/presentation/screens/welcome_screen.dart';

class AppRouter {
  Route? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case welcomeScreenRoute:
        return MaterialPageRoute(builder: (_) => WelcomeScreen());
    }
  }
}
