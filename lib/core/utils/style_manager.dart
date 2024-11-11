import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../theme/colors.dart';
import '../theme/fonts.dart';

// ignore: unused_element

class StyleManager {
  static TextStyle _getTextStyle(
      double fontSize, FontWeight fontWeight, Color color) {
    return TextStyle(
      fontFamily: FontManager.fontFamily,
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
    );
  }

// regular style
  static TextStyle getRegularStyle(
      {double fontSize = FontSize.s12, required Color color}) {
    return _getTextStyle(fontSize, FontWeightManager.regular, color);
  }

// light style
  static TextStyle getLightStyle(
      {double fontSize = FontSize.s12, required Color color}) {
    return _getTextStyle(fontSize, FontWeightManager.light, color);
  }

// medium style
  static TextStyle getMediumStyle(
      {double fontSize = FontSize.s12, required Color color}) {
    return _getTextStyle(fontSize, FontWeightManager.medium, color);
  }

// bold style
  static TextStyle getBoldStyle(
      {double fontSize = FontSize.s12, required Color color}) {
    return _getTextStyle(fontSize, FontWeightManager.bold, color);
  }

// semibold style
  static TextStyle getSemiBoldStyle(
      {double fontSize = FontSize.s12, required Color color}) {
    return _getTextStyle(fontSize, FontWeightManager.semiBold, color);
  }

  //>>>>>>>>>borders<<<<<<<<<<<
  static OutlineInputBorder defaultBorderFields() {
    return OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: BorderSide(color: ColorsManager.greyMed.withOpacity(.6)));
  }

  static OutlineInputBorder withoutBorderFields() {
    return OutlineInputBorder(
        borderRadius: BorderRadius.circular(20.r), borderSide: BorderSide.none);
  }

}
