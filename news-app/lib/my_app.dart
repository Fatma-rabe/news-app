import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/config/theme/app_theme.dart';
import 'package:news_app/core/providers/settings_provider.dart';
import 'package:news_app/core/utils/routes_manager.dart';
import 'package:provider/provider.dart';

import 'core/providers/news_provider.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of the application.
  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => SettingsProvider()..loadSettings()),
        ChangeNotifierProvider(create: (_) => NewsProvider()),],
      child: ScreenUtilInit(
        designSize: Size(412, 870),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) => Consumer<SettingsProvider>(
          builder: (context, settings, child) => MaterialApp(
            debugShowCheckedModeBanner: false,
            onGenerateRoute: RoutesManager.router,
            initialRoute: RoutesManager.splash,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode: settings.themeMode,
          ),
        ),
      ),
    );
  }
}
