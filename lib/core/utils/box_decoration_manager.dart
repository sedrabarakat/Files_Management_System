import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../theme/colors.dart';


class BoxDecorationManager {
  static BoxDecoration opacityCircular = BoxDecoration(
      borderRadius: BorderRadius.circular(10),
      color: ColorsManager.white.withOpacity(.1));

  static BoxDecoration roundedBorder20({Color? color}) {
    return BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: color ?? ColorsManager.white);
  }

  static BoxDecoration roundedBorder10({Color? color}) {
    return BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: color ?? ColorsManager.white);
  }

  static BoxDecoration rounded20WithShadow({Color? color,Color ? shadowColor}) {
    return BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: color ?? ColorsManager.white,
        boxShadow: [
          BoxShadow(
            color: shadowColor ?? ColorsManager.primary.withOpacity(.35),
            offset: Offset(4, 5),
            blurRadius: 10
          )
        ],
    );
  }

  static BoxDecoration shadow({Color? color,Color ? shadowColor,required context}) {
    return BoxDecoration(
      color: color ?? ColorsManager.white,
      boxShadow: [
        BoxShadow(
            color: shadowColor ?? Theme.of(context).shadowColor,
            offset: Offset(4, 5),
            blurRadius: 10
        )
      ],
    );
  }

  static BoxDecoration circularShape ({
    Color ? circleColor,
    Color ? shadowColor
}){
    return  BoxDecoration(
      shape: BoxShape.circle,
      color: circleColor ?? ColorsManager.white
    );
  }



}
