import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:task_manager/core/di/injection_container.dart';
import 'package:task_manager/core/env/app_config.dart';
import 'package:task_manager/core/env/environment.dart';
import 'package:task_manager/core/localization/generated/app_localizations.dart';
import 'package:task_manager/core/routing/app_router.dart';
import 'package:task_manager/core/routing/services/auth_service.dart';
import 'package:task_manager/core/storage/storage_service.dart';
import 'package:task_manager/core/theme/app_theme.dart';
import 'package:task_manager/core/utils/bloc_providers_setup.dart';

Future<void> mainCommon(Environment env) async {
  WidgetsFlutterBinding.ensureInitialized();

  await SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  AppConfig.init(env);
  await setupDI();
  await StorageService.init();

  await sl<AuthService>().checkLogin();
  runApp(const TllexApp());
}

Future<void> main() async {
  await mainCommon(Environment.prod);
}

class TllexApp extends StatelessWidget {
  const TllexApp({super.key});

  @override
  Widget build(BuildContext context) {
    final appRouter = sl<AppRouter>();
    return BlocProvidersSetup(
      child: ScreenUtilInit(
        designSize: const Size(393, 852),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return MaterialApp.router(
            routerConfig: appRouter.router,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            theme: AppTheme.light(),
            darkTheme: AppTheme.dark(),
            themeMode: ThemeMode.light,
          );
        },
      ),
    );
  }
}
