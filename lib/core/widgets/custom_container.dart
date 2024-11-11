import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/colors.dart';
import '../utils/box_decoration_manager.dart';

class CustomContainer extends StatelessWidget{
  Widget ? child;
  double ? topPad;
  double ? leftPad;
  double ? rightPad;
  Decoration ? decoration;
  double ? height;
  double ? width;


  CustomContainer({super.key,this.child,this.leftPad,this.rightPad,this.topPad,this.decoration,
  this.height,this.width});

  @override
  Widget build(BuildContext context) {
    return  Container(
      height: height,
      width: width,
      padding: EdgeInsets.only(
        top:   topPad ??50.h,
        left:  leftPad ??40.w,
        right: rightPad ??40.w,
      ),
      decoration:decoration ?? BoxDecorationManager.topRoundedLRBorder(
        color: ColorsManager.white,rounded: 35.r
      )
       /*   .copyWith(
        boxShadow: BoxDecorationManager.shadowList(
          color: ColorsManager.lightGray,
          spreadRadius: 8
        ))*/
      ,
      child: child,
    );
  }
}