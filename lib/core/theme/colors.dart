import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  static const Color darkBackground = Color(0xFF272735);
  static const Color almostBlack = Color(0xFF0A0610);
  static const Color black = Color(0xFF000000);
  static const Color white = Color(0xFFFFFFFF);
  static const Color deepPurple = Color(0xFF1C1922);
  static const Color lightGreen = Color(0xFF7AD556);
  static const Color cyan = Color(0xFF00FFFF);
  static const Color greyText = Color(0xFF676D75);
  static const Color greyColor = Color(0xFF3B3D40);
  static const Color darkGreen = Color(0xFF405039);
  static const Color brightRed = Color(0xFFEB4817);
  static const Color darkGrey = Color(0xFF949597);
  static const Color charcoal = Color(0xFF373A3F);
  static const Color danger = Color(0xFFE83838);
  static const Color lightGrey = Color(0xFFD9D9D9);

  static const Color boxShadowBase = Color(0xFF84E861);
  static const Color lightGreenBase = Color(0xFFA0FF66);
  static const Color redBase = Color(0xFFFF6362);
  static const Color dangerBase = Color(0xFFE31C1C);
  static const Color transparent = Colors.transparent;
  static const Color lightGreyText = Color(0xFF71717A);
  static const Color lightBorderColor = Color(0xFFE4E4E7);
  static const Color dangerBaseTextColor = Color(0xFFE41919);
  static const Color whiteText = Color(0xFFEDF3FF);
  static const Color disabledTextColor = Color(0xFF797474);
  static const LinearGradient borderGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color.fromRGBO(39, 39, 53, 0.4),
      Color.fromRGBO(81, 126, 70, 0.35),
      Color.fromRGBO(122, 213, 86, 0.3),
    ],
  );
  static const LinearGradient textGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [
      Color(0xFF406F2D),
      Color(0xFF7AD556),
    ],
  );
}

ThemeData darkThemeData = ThemeData(
  brightness: Brightness.dark,
  colorScheme: const ColorScheme.dark(),
  textTheme: GoogleFonts.interTextTheme(),
  scaffoldBackgroundColor: AppColors.almostBlack,
  appBarTheme: const AppBarTheme(
    backgroundColor: AppColors.almostBlack,
  ),
  // progressIndicatorTheme: const ProgressIndicatorThemeData(
  //   color: AppColors.lightGreen,
  //   linearTrackColor: AppColors.lightGreen,
  //   circularTrackColor: AppColors.lightGreen,
  //   refreshBackgroundColor: AppColors.lightGreen,
  // ),
);
