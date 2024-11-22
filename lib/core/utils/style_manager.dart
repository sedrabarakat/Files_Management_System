import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../theme/colors.dart';
import '../theme/fonts.dart';

// ignore: unused_element

class StyleManager {
  static TextStyle _getTextStyle(
      {required double fontSize,required FontWeight fontWeight,required Color color,
        String ? fontFamily}) {
    return TextStyle(
      fontFamily: fontFamily ?? FontManager.fontFamily,
      color: color,
      fontSize: fontSize,
      fontWeight: fontWeight,
    );
  }

// regular style
  static TextStyle getRegularStyle(
      {double fontSize = FontSize.s12, required Color color}) {
    return _getTextStyle(fontSize: fontSize,fontWeight:
    FontWeightManager.regular, color: color);
  }

// light style
  static TextStyle getLightStyle(
      {double fontSize = FontSize.s12, required Color color}) {
    return _getTextStyle(fontSize: fontSize,fontWeight: FontWeightManager.light,color:  color);
  }

// medium style
  static TextStyle getMediumStyle(
      {double fontSize = FontSize.s12, required Color color}) {
    return _getTextStyle(fontSize:fontSize, fontWeight :FontWeightManager.medium, color:  color);
  }

// bold style
  static TextStyle getBoldStyle(
      {double fontSize = FontSize.s12, required Color color}) {
    return _getTextStyle(fontSize: fontSize, fontWeight :FontWeightManager.bold, color:  color);
  }

// semibold style
  static TextStyle getSemiBoldStyle(
      {double fontSize = FontSize.s12, required Color color}) {
    return _getTextStyle(fontSize: fontSize, fontWeight :FontWeightManager.semiBold, color:  color);
  }

  static TextStyle mediumLobsterStyle(){
    return _getTextStyle(
        fontSize: 17.sp,
        fontWeight: FontWeight.w500,
        color:ColorsManager.white,
        fontFamily : FontManager.lobsterFamily);
  }
  //>>>>>>>>>borders<<<<<<<<<<<
  static OutlineInputBorder defaultBorderFields() {
    return OutlineInputBorder(
        borderRadius: BorderRadius.circular(8.r),
        borderSide: BorderSide(color: ColorsManager.primary.withOpacity(.6)));
  }

  static OutlineInputBorder withoutBorderFields() {
    return OutlineInputBorder(
        borderRadius: BorderRadius.circular(20.r), borderSide: BorderSide.none);
  }

}
