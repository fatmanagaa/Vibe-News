import 'package:flutter/material.dart';

import 'app_colors.dart';
import 'app_styles.dart';

class AppTheme {
  static final ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor: AppColors.whiteColor,
    splashColor: AppColors.blackColor,
    scaffoldBackgroundColor: AppColors.whiteColor,
    colorScheme: const ColorScheme.light(
      primary: AppColors.blackColor,
      onPrimary: AppColors.whiteColor,
      surface: AppColors.whiteColor,
      onSurface: AppColors.blackColor,
    ),
    appBarTheme: const AppBarTheme(
      titleTextStyle: TextStyle(color: AppColors.blackColor, fontSize: 20, fontWeight: FontWeight.w500),
      backgroundColor: AppColors.whiteColor,
      iconTheme: IconThemeData(color: AppColors.blackColor),
      centerTitle: true,
      elevation: 0,
    ),
    textTheme: TextTheme(
      labelLarge: AppStyles.bold16Black,
      labelSmall: AppStyles.medium12grey,
      labelMedium: AppStyles.medium14Black,
      headlineMedium: AppStyles.medium24Black,
      headlineLarge: AppStyles.medium20Black,
      headlineSmall: AppStyles.bold30Black,
    ),
  );

  static final ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: AppColors.blackColor,
    splashColor: AppColors.whiteColor,
    scaffoldBackgroundColor: AppColors.blackColor,
    colorScheme: const ColorScheme.dark(
      primary: AppColors.whiteColor,
      onPrimary: AppColors.blackColor,
      surface: AppColors.blackColor,
      onSurface: AppColors.whiteColor,
    ),
    appBarTheme: const AppBarTheme(
      titleTextStyle: TextStyle(color: AppColors.whiteColor, fontSize: 20, fontWeight: FontWeight.w500),
      centerTitle: true,
      backgroundColor: AppColors.blackColor,
      iconTheme: IconThemeData(color: AppColors.whiteColor),
      elevation: 0,
    ),
    textTheme: TextTheme(
      labelLarge: AppStyles.bold16White,
      labelMedium: AppStyles.medium14White,
      labelSmall: AppStyles.medium14White,
      headlineMedium: AppStyles.medium24White,
      headlineLarge: AppStyles.medium20White,
      headlineSmall: AppStyles.bold30White,
    ),
  );
}
