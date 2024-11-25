
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../utils/app_size.dart';
import '../utils/style_manager.dart';
import 'colors.dart';
import 'fonts.dart';

ThemeData getApplicationTheme() {
  return ThemeData(
    scaffoldBackgroundColor: ColorsManager.white,

    // main colors
    primaryColor: ColorsManager.primary,
    disabledColor: ColorsManager.black,

    // cardView theme
    cardTheme:   const CardTheme(
      color: ColorsManager.white,
      elevation: AppSizeManager.s4,
      shadowColor: ColorsManager.black,
    ),

    // app bar theme
    appBarTheme: AppBarTheme(
      centerTitle: true,
      color: ColorsManager.primary,
      elevation: AppSizeManager.s4,
      titleTextStyle: StyleManager.getRegularStyle(
        color: ColorsManager.white,
        fontSize: FontSize.s16,
      ),
    ),


    // button theme
    buttonTheme:  const ButtonThemeData(
      hoverColor: ColorsManager.primary,
      focusColor: ColorsManager.primary,
      splashColor: ColorsManager.primary,
      highlightColor: ColorsManager.primary,
      disabledColor: ColorsManager.black,
      buttonColor: ColorsManager.primary,
    ),

    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: ColorsManager.primary,
        surfaceTintColor: ColorsManager.primary,
        overlayColor: ColorsManager.primary,
        textStyle: StyleManager.getLightStyle(color: ColorsManager.primary)
      ),
    ),
    // elevated button theme
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: ColorsManager.primary,
        textStyle: StyleManager.getRegularStyle(
          color: ColorsManager.white,
          fontSize: FontSize.s18.sp,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppSizeManager.s12),
        ),
      ),
    ),

    // text theme

    // input decoration theme (text form field)
    inputDecorationTheme: InputDecorationTheme(
      contentPadding: const EdgeInsets.all(AppPadding.p8),
      hintStyle:
      StyleManager.getRegularStyle(color: ColorsManager.black, fontSize: FontSize.s14),
      labelStyle:
      StyleManager.getMediumStyle(color: ColorsManager.black, fontSize: FontSize.s14),
      errorStyle:
      StyleManager.getRegularStyle(color: ColorsManager.red, fontSize: FontSize.s14),

      // enable border style
      enabledBorder:  const OutlineInputBorder(
          borderSide:
          BorderSide(color: ColorsManager.primary, width: AppSizeManager.s1_5),
          borderRadius: BorderRadius.all(Radius.circular(AppSizeManager.s8))),

      // focus border style
      focusedBorder: const OutlineInputBorder(
          borderSide: BorderSide(color: ColorsManager.black, width: AppSizeManager.s1_5),
          borderRadius: BorderRadius.all(Radius.circular(AppSizeManager.s8))),

      // error border style
      errorBorder: const OutlineInputBorder(
          borderSide:
          BorderSide(color: ColorsManager.red, width: AppSizeManager.s1_5),
          borderRadius: BorderRadius.all(Radius.circular(AppSizeManager.s8))),

      // focus error border
      focusedErrorBorder:  const OutlineInputBorder(
          borderSide:
          BorderSide(color: ColorsManager.primary, width: AppSizeManager.s1_5),
          borderRadius: BorderRadius.all(Radius.circular(AppSizeManager.s8))),
    ),
  );
}