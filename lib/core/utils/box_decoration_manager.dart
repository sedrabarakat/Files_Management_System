import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../theme/colors.dart';


class BoxDecorationManager {
  static BoxDecoration opacityCircular = BoxDecoration(
      borderRadius: BorderRadius.circular(10.sp),
      color: ColorsManager.white.withOpacity(.1));

  static BoxDecoration roundedBorder20({Color? color}) {
    return BoxDecoration(
        borderRadius: BorderRadius.circular(20.sp),
        color: color ?? ColorsManager.white);
  }

  static BoxDecoration roundedBorder10({Color? color}) {
    return BoxDecoration(
        borderRadius: BorderRadius.circular(10.sp),
        color: color ?? ColorsManager.white);
  }




}
