import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:zoom_boom/core/theme/colors.dart';

enum AppFontFamily {
  inter,
  poppins,
  k2d,
  kumbhSans,
  kronaOne,
}

extension AppFontFamilyExtension on AppFontFamily {
  String get name {
    switch (this) {
      case AppFontFamily.inter:
        return 'Inter';
      case AppFontFamily.poppins:
        return 'Poppins';
      case AppFontFamily.k2d:
        return 'K2D';
      case AppFontFamily.kumbhSans:
        return 'Kumbh Sans';
      case AppFontFamily.kronaOne:
        return 'Krona One';
    }
  }
}

abstract class AppFonts {
  // Light fonts
  static TextStyle light10({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w300,
        fontSize: 10.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle light12({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w300,
        fontSize: 12.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle light14({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w300,
        fontSize: 14.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle light16({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w300,
        fontSize: 16.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle light18({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w300,
        fontSize: 18.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle light20({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w300,
        fontSize: 20.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle light22({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w300,
        fontSize: 22.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle light24({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w300,
        fontSize: 24.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle light26({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w300,
        fontSize: 26.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle light28({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w300,
        fontSize: 28.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle light30({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w300,
        fontSize: 30.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  // Regular fonts
  static TextStyle regular10({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w400,
        fontSize: 10.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle regular12({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w400,
        fontSize: 12.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle regular14({
    Color color = AppColors.white,
    double? height,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    AppFontFamily font = AppFontFamily.inter,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w400,
        fontSize: 14.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle regular16({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    Color? decorationColor,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w400,
        fontSize: 16.sp,
        color: color,
        height: height,
        decorationColor: decorationColor,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle regular18({
    Color color = AppColors.white,
    double? height,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    AppFontFamily font = AppFontFamily.inter,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w400,
        fontSize: 18.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle regular20({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w400,
        fontSize: 20.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle regular22({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w400,
        fontSize: 22.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle regular24({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w400,
        fontSize: 24.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle regular26({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w400,
        fontSize: 26.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle regular28({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w400,
        fontSize: 28.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle regular30({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w400,
        fontSize: 30.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle regular64({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w400,
        fontSize: 64.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  // Medium fonts
  static TextStyle medium10({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w500,
        fontSize: 10.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle medium12({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w500,
        fontSize: 12.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle medium14({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w500,
        fontSize: 14.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle medium16({
    Color color = AppColors.white,
    double? height,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
    AppFontFamily font = AppFontFamily.inter,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w500,
        fontSize: 16.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle medium18({
    Color color = AppColors.white,
    double? height,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    AppFontFamily font = AppFontFamily.inter,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w500,
        fontSize: 18.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle medium20({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w500,
        fontSize: 20.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle medium22({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w500,
        fontSize: 22.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle medium24({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w500,
        fontSize: 24.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle medium26({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w500,
        fontSize: 26.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle medium28({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w500,
        fontSize: 28.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle medium30({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w500,
        fontSize: 30.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle medium32({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w500,
        fontSize: 32.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  // Semibold fonts
  static TextStyle semibold10({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w600,
        fontSize: 10.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle semibold12({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w600,
        fontSize: 12.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle semibold14({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w600,
        fontSize: 14.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle semibold16({
    Color color = AppColors.white,
    double? height,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
    AppFontFamily font = AppFontFamily.inter,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w600,
        fontSize: 16.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle semibold18({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    Color? decorationColor,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w600,
        fontSize: 18.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        decorationColor: decorationColor,
        fontStyle: fontStyle,
      );

  static TextStyle semibold20({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w600,
        fontSize: 20.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle semibold22({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w600,
        fontSize: 22.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle semibold24({
    Color color = AppColors.white,
    double? height,
    FontStyle? fontStyle,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w600,
        fontSize: 24.sp,
        color: color,
        height: height,
        fontStyle: fontStyle,
        decoration: decoration ?? textDecoration,
      );

  static TextStyle semibold26({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w600,
        fontSize: 26.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle semibold28({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w600,
        fontSize: 28.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle semibold30({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w600,
        fontSize: 30.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle semibold32({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w600,
        fontSize: 32.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle semibold40({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.poppins,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w600,
        fontSize: 40.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle semibold48({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.poppins,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w600,
        fontSize: 48.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  // Bold fonts
  static TextStyle bold12({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    FontStyle? fontStyle,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w700,
        fontSize: 12.sp,
        color: color,
        height: height,
        fontStyle: fontStyle,
        decoration: decoration ?? textDecoration,
      );

  static TextStyle bold14({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w700,
        fontSize: 14.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle bold16({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    FontStyle? fontStyle,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w700,
        fontSize: 16.sp,
        color: color,
        fontStyle: fontStyle,
        height: height,
        decoration: decoration ?? textDecoration,
      );

  static TextStyle bold18({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w700,
        fontSize: 18.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle bold20({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w700,
        fontSize: 20.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle bold22({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w700,
        fontSize: 22.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle bold24({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w700,
        fontSize: 24.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle bold26({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w700,
        fontSize: 26.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle bold28({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w700,
        fontSize: 28.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle bold30({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w700,
        fontSize: 30.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle bold40({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w700,
        fontSize: 40.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  // Heavy fonts
  static TextStyle heavy12({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w800,
        fontSize: 12.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle heavy14({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w800,
        fontSize: 14.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle heavy16({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    FontStyle? fontStyle,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w800,
        fontSize: 16.sp,
        color: color,
        height: height,
        fontStyle: fontStyle,
        decoration: decoration ?? textDecoration,
      );

  static TextStyle heavy18({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w800,
        fontSize: 18.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle heavy20({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w800,
        fontSize: 20.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle heavy22({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w800,
        fontSize: 22.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle heavy24({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    FontStyle? fontStyle,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w800,
        fontSize: 24.sp,
        color: color,
        height: height,
        fontStyle: fontStyle,
        decoration: decoration ?? textDecoration,
      );

  static TextStyle heavy26({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w800,
        fontSize: 26.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );

  static TextStyle heavy28({
    Color color = AppColors.white,
    double? height,
    AppFontFamily font = AppFontFamily.inter,
    TextDecoration? decoration,
    TextDecoration? textDecoration,
    FontStyle? fontStyle,
  }) =>
      GoogleFonts.getFont(
        font.name,
        fontWeight: FontWeight.w800,
        fontSize: 28.sp,
        color: color,
        height: height,
        decoration: decoration ?? textDecoration,
        fontStyle: fontStyle,
      );
}
