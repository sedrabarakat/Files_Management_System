// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../theme/colors.dart';
import '../utils/style_manager.dart';
import 'custom_text/custom_text.dart';

class CustomButton extends StatelessWidget {

  CustomButton({
    super.key,
    this.height,
    this.width,
    required this.onPress,
    required this.title,
  });

  double? height;
  double? width;
  final VoidCallback onPress;
  final String title;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      onTap: () {
        onPress();
      },
      child: Container(
        alignment: Alignment.center,
        height: height ?? 70.h,
        width: width ,
        decoration: BoxDecoration(
          color: ColorsManager.primary,
          borderRadius: BorderRadius.circular(30.r),
        ),
        child: CustomText(
          title: title,
          style: StyleManager.getSemiBoldStyle(
            color: Colors.white,
            fontSize: 20.sp,
          ),
        ),
      ),
    );
  }
}
