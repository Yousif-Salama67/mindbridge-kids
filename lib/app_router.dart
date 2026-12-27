import 'package:material_ui/material_ui.dart';
import 'package:mindbridge/constants/strings.dart';
import 'package:mindbridge/presentation/screens/acc_cards_screen.dart';
import 'package:mindbridge/presentation/screens/activities_screen.dart';
import 'package:mindbridge/presentation/screens/home_screen.dart';
import 'package:mindbridge/presentation/screens/welcome_screen.dart';
import 'package:mindbridge/presentation/screens/chat_screen.dart';
import 'package:mindbridge/presentation/screens/feelings_screen.dart';
class AppRouter {
  Route? generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case welcomeScreenRoute:
        return MaterialPageRoute(builder: (_) => WelcomeScreen());

      case homeScreenRoute:
        return MaterialPageRoute(builder: (_) => HomeScreen());

      // case chatScreenRoute:
      //   return MaterialPageRoute(builder: (_) => ChatScreen());

      case feelingsScreenRoute: 
        return MaterialPageRoute(builder: (_) => FeelingsScreen());
      
      case activitiesScreenRoute: 
        return MaterialPageRoute(builder: (_) => ActivitiesScreen());
      
      case accCardsScreenScreenRoute: 
        return MaterialPageRoute(builder: (_) => AccCardsScreen());
      
      default:
        return null;
    }
  }
}
