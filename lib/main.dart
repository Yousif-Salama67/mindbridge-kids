import 'package:material_ui/material_ui.dart';
import 'package:material_ui/material_ui.dart' hide GlobalMaterialLocalizations;
import 'package:mindbridge/app_router.dart';
import 'package:mindbridge/constants/my_colors.dart';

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

      theme: ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: MyColors.primaryColor,
    ),
    splashFactory: NoSplash.splashFactory,
  ),
      locale: const Locale('ar'),

      supportedLocales: const [Locale('ar'), Locale('en')],

      localizationsDelegates: GlobalMaterialLocalizations.delegates,

      onGenerateRoute: appRouter.generateRoute,
    );
  }
}
