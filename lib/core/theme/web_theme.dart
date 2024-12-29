import 'package:flutter/material.dart';
import '../utils/style_manager.dart';
import 'colors.dart';

class WebTheme {
  // Light Theme
  static ThemeData lightTheme(BuildContext context) {
    return ThemeData(
        brightness: Brightness.light,
        primaryColor: ColorsManager.primary,
        scaffoldBackgroundColor: ColorsManager.basicBackground,
        appBarTheme: const AppBarTheme(
          color: ColorsManager.primary,
          iconTheme: IconThemeData(color: Colors.white),
        ),
        colorScheme: const ColorScheme.light(
          primary: ColorsManager.primary,
          secondary: Colors.black,
          tertiary: ColorsManager.secondary,
          onPrimary: Colors.white,
          onSecondary: Colors.white,
        ),
        buttonTheme: const ButtonThemeData(
          buttonColor: ColorsManager.yellow,
          textTheme: ButtonTextTheme.primary,
        ),
        floatingActionButtonTheme: const FloatingActionButtonThemeData(
          backgroundColor: ColorsManager.yellow,
        ),
        listTileTheme: ListTileThemeData(
          titleTextStyle: StyleManager.mediumPoppinsStyle(
              context: context, color: ColorsManager.primary),
          textColor: ColorsManager.primary,
          selectedColor: ColorsManager.primary,
          tileColor: ColorsManager.white,
          selectedTileColor: ColorsManager.primary,
        ),
        shadowColor: ColorsManager.primary.withOpacity(.5),
        iconTheme: const IconThemeData(color: ColorsManager.primary),
         
      drawerTheme:
      DrawerThemeData(
        backgroundColor: ColorsManager.white,
        shadowColor:ColorsManager.primary,
      ),);
        
        
  }

  // Dark Theme
  static ThemeData darkTheme(context) {
    return ThemeData(
        primaryColor: ColorsManager.primaryDark,
        scaffoldBackgroundColor: ColorsManager.basicDarkBackground,
        appBarTheme: const AppBarTheme(
          color: ColorsManager.primaryDark,
          titleTextStyle: TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
          iconTheme: IconThemeData(color: Colors.white),
        ),
        datePickerTheme: DatePickerThemeData(
          backgroundColor: ColorsManager.primaryDark2
        ),
        iconTheme: const IconThemeData(color: ColorsManager.white),
        textTheme: const TextTheme(
          titleMedium: TextStyle(color: ColorsManager.white),
          titleLarge: TextStyle(color: ColorsManager.white),
          labelLarge: TextStyle(color: ColorsManager.white),
          labelMedium: TextStyle(color: ColorsManager.white),
        ),
        listTileTheme: ListTileThemeData(
          style: ListTileStyle.drawer,
          titleTextStyle:
          StyleManager.mediumPoppinsStyle(
              context: context,
              color: ColorsManager.white),
          textColor: ColorsManager.white,
          iconColor: ColorsManager.white,
          selectedColor: ColorsManager.basicDarkBackground,
          selectedTileColor: ColorsManager.basicDarkBackground,
        ),
        drawerTheme: DrawerThemeData(
              backgroundColor: ColorsManager.primaryDark,
              shadowColor: ColorsManager.
                primaryDark.withOpacity(.2),
            ),
        colorScheme: const ColorScheme.dark(
          primary: ColorsManager.primaryDark,
          secondary: ColorsManager.primaryDark,
          onPrimary: Colors.white,
          onSecondary: Colors.white,
        ),
        buttonTheme: const ButtonThemeData(
          buttonColor: ColorsManager.yellow,
          textTheme: ButtonTextTheme.primary,
        ),
        shadowColor: ColorsManager.black.withOpacity(.5));
  }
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