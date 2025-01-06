import 'package:flutter/material.dart';
import 'package:internet_apps/core/helpers/dimensions_helper.dart';
import 'package:universal_html/js.dart';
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

  static TextStyle mediumLobsterStyle({
    required BuildContext context,
    double ? fontSize,
    Color ? color
}){
    return _getTextStyle(
        fontSize: DimensionsHelper.fontSize(context,fontSize ?? 2.5),
        fontWeight: FontWeight.w500,
        color: color ?? ColorsManager.white,
        fontFamily : FontManager.lobsterFamily);
  }


  static TextStyle boldPoppinsStyle(
      { required BuildContext context,Color color = Colors.white, double ? fontSize }) {
    return TextStyle(
        color: color,
        fontSize: DimensionsHelper.fontSize(context,fontSize ?? 2.2),
        fontWeight: FontWeightManager.bold,
        fontFamily: FontManager.poppinsFamily);
  }

  static TextStyle mediumPoppinsStyle(
      { required BuildContext context,Color color = Colors.white, double ? fontSize,FontWeight ? fontWeight}) {
    return TextStyle(
        color: color,
        fontSize:  DimensionsHelper.fontSize(context,fontSize ?? 1.8),
        fontWeight: fontWeight ?? FontWeightManager.medium,
        fontFamily: FontManager.poppinsFamily);
  }

  static TextStyle regularPoppinsStyle(
      { required BuildContext context,Color color = Colors.white, double ? fontSize,FontWeight ? fontWeight}) {
    return TextStyle(
        color: color,
        fontSize:  DimensionsHelper.fontSize(context,fontSize ?? 1.6),
        fontWeight: fontWeight ?? FontWeightManager.regular,
        fontFamily: FontManager.poppinsFamily);
  }

  static TextStyle thinPoppinsStyle(
      { required BuildContext context,Color  ? color, double ? fontSize}) {
    return TextStyle(
        color: color ?? ColorsManager.white,
        fontSize:  DimensionsHelper.fontSize(context,fontSize ?? 1),
        fontWeight: FontWeightManager.thin,
        fontFamily: FontManager.poppinsFamily);
  }
  //>>>>>>>>>borders<<<<<<<<<<<
  static OutlineInputBorder defaultBorderFields() {
    return OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        //borderSide: BorderSide(color: ColorsManager.primary.withOpacity(.6))
        );
  }

  static OutlineInputBorder withoutBorderFields() {
    return OutlineInputBorder(

        borderRadius: BorderRadius.circular(20), borderSide: BorderSide.none);
  }

}
