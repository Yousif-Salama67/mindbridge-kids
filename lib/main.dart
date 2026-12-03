import 'package:material_ui/material_ui.dart';
import 'package:mindbridge/app_router.dart';

void main() {
  runApp(MindBridge(appRouter: AppRouter(),));
}

class MindBridge extends StatelessWidget {
  const MindBridge({super.key, required this.appRouter});
  final AppRouter appRouter;
  @override
  Widget build(BuildContext context) {   return MaterialApp(
      debugShowCheckedModeBanner: false,
      onGenerateRoute: appRouter.generateRoute,
    );
  }
}
