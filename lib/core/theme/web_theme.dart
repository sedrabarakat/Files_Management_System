
import 'package:flutter/material.dart';
import 'colors.dart';


class WebTheme {

  // Light Theme
  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    primaryColor:     ColorsManager.primary,
    scaffoldBackgroundColor: Colors.white,
    appBarTheme:const AppBarTheme(
      color: ColorsManager.primary,
      iconTheme: IconThemeData(color: Colors.white),
    ),
    colorScheme: ColorScheme.light(
      primary:  ColorsManager.primary,
      secondary: Colors.black,
      tertiary: ColorsManager.accentLight,
      onPrimary: Colors.white,
      onSecondary: Colors.white,
    ),
    buttonTheme: ButtonThemeData(
      buttonColor: ColorsManager.yellow,
      textTheme: ButtonTextTheme.primary,
    ),
    floatingActionButtonTheme: FloatingActionButtonThemeData(
      backgroundColor: ColorsManager.yellow,
    ),
  );

  // Dark Theme
  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    primaryColor: ColorsManager.primary,
    scaffoldBackgroundColor:ColorsManager.primary,
    appBarTheme: const  AppBarTheme(
      color: Colors.black,
      titleTextStyle: TextStyle(
        color: Colors.white,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
      iconTheme: IconThemeData(color: Colors.white),
    ),
    colorScheme: ColorScheme.dark(
      primary:   ColorsManager.primary,
      secondary: ColorsManager.black,
      tertiary: ColorsManager.accentLight,
      onPrimary: Colors.white,
      onSecondary: Colors.white,
    ),
    buttonTheme: ButtonThemeData(
      buttonColor: ColorsManager.yellow,
      textTheme: ButtonTextTheme.primary,
    ),
  );
}

//ThemeData(
//     scaffoldBackgroundColor: ColorsManager.white,
//
//     // main colors
//     primaryColor: ColorsManager.primary,
//     disabledColor: ColorsManager.black,
//
//     // cardView theme
//     cardTheme:   CardTheme(
//       color: ColorsManager.white,
//       elevation: AppSizeManager.s4,
//       shadowColor: ColorsManager.black,
//     ),
//
//     // app bar theme
//     appBarTheme: AppBarTheme(
//       centerTitle: true,
//       color: ColorsManager.primary,
//       elevation: AppSizeManager.s4,
//       titleTextStyle: StyleManager.getRegularStyle(
//         color: ColorsManager.white,
//         fontSize: FontSize.s16,
//       ),
//     ),
//
//
//     // button theme
//     buttonTheme:  ButtonThemeData(
//       hoverColor: ColorsManager.primary,
//       focusColor: ColorsManager.primary,
//       splashColor: ColorsManager.primary,
//       highlightColor: ColorsManager.primary,
//       disabledColor: ColorsManager.black,
//       buttonColor: ColorsManager.primary,
//     ),
//
//     textButtonTheme: TextButtonThemeData(
//       style: TextButton.styleFrom(
//         foregroundColor: ColorsManager.primary,
//         surfaceTintColor: ColorsManager.primary,
//         overlayColor: ColorsManager.primary,
//         textStyle: StyleManager.getLightStyle(color: ColorsManager.primary)
//       ),
//     ),
//     // elevated button theme
//     elevatedButtonTheme: ElevatedButtonThemeData(
//       style: ElevatedButton.styleFrom(
//         backgroundColor: ColorsManager.primary,
//         textStyle: StyleManager.getRegularStyle(
//           color: ColorsManager.white,
//           fontSize: FontSize.s18,
//         ),
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(AppSizeManager.s12),
//         ),
//       ),
//     ),
//
//     // text theme
//
//     // input decoration theme (text form field)
//     inputDecorationTheme: InputDecorationTheme(
//       contentPadding: const EdgeInsets.all(AppPadding.p8),
//       hintStyle:
//       StyleManager.getRegularStyle(color: ColorsManager.black, fontSize: FontSize.s14),
//       labelStyle:
//       StyleManager.getMediumStyle(color: ColorsManager.black, fontSize: FontSize.s14),
//       errorStyle:
//       StyleManager.getRegularStyle(color: ColorsManager.red, fontSize: FontSize.s14),
//
//       // enable border style
//       enabledBorder:  OutlineInputBorder(
//           borderSide:
//           BorderSide(color: ColorsManager.primary, width: AppSizeManager.s1_5),
//           borderRadius: BorderRadius.all(Radius.circular(AppSizeManager.s8))),
//
//       // focus border style
//       focusedBorder: const OutlineInputBorder(
//           borderSide: BorderSide(color: ColorsManager.black, width: AppSizeManager.s1_5),
//           borderRadius: BorderRadius.all(Radius.circular(AppSizeManager.s8))),
//
//       // error border style
//       errorBorder: const OutlineInputBorder(
//           borderSide:
//           BorderSide(color: ColorsManager.red, width: AppSizeManager.s1_5),
//           borderRadius: BorderRadius.all(Radius.circular(AppSizeManager.s8))),
//
//       // focus error border
//       focusedErrorBorder:  OutlineInputBorder(
//           borderSide:
//           BorderSide(color: ColorsManager.primary, width: AppSizeManager.s1_5),
//           borderRadius: BorderRadius.all(Radius.circular(AppSizeManager.s8))),
//     ),
//   );