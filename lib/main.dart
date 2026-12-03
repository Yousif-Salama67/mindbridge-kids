import 'package:material_ui/material_ui.dart';
import 'package:material_ui/material_ui.dart' hide GlobalMaterialLocalizations;
import 'package:mindbridge/app_router.dart';

void main() {
  runApp(MindBridge(appRouter: AppRouter()));
}

class MindBridge extends StatelessWidget {
  const MindBridge({super.key, required this.appRouter});
  final AppRouter appRouter;
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      locale: const Locale('ar'),

      supportedLocales: const [Locale('ar'), Locale('en')],

      localizationsDelegates: GlobalMaterialLocalizations.delegates,

      onGenerateRoute: appRouter.generateRoute,
    );
  }
}
