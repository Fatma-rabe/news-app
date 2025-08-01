import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/config/theme/app_styles.dart';
import 'package:news_app/core/utils/colors_manager.dart';

class AppTheme {
  static final ThemeData light = ThemeData(
    brightness: Brightness.light,
    appBarTheme: AppBarTheme(
      iconTheme: const IconThemeData(color: ColorsManager.white),
      color: ColorsManager.green,
      titleTextStyle: AppStyles.appBar,
      centerTitle: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(50.r)),
      ),
    ),
    drawerTheme: const DrawerThemeData(
      backgroundColor: ColorsManager.white,
    ),
    scaffoldBackgroundColor: Colors.transparent,
  );

  static final ThemeData dark = ThemeData(
    brightness: Brightness.dark,
    appBarTheme: AppBarTheme(
      iconTheme: const IconThemeData(color: Colors.white),
      color: Colors.grey[900],
      titleTextStyle: AppStyles.appBar.copyWith(color: Colors.white),
      centerTitle: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(50.r)),
      ),
    ),
    drawerTheme: const DrawerThemeData(
      backgroundColor: Colors.black,
    ),
    scaffoldBackgroundColor: Colors.black,
  );
}