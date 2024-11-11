// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/colors.dart';
import '../utils/style_manager.dart';
import 'custom_text/custom_text.dart';

class CustomTextButton extends StatelessWidget {
  CustomTextButton({
    super.key,
    required this.title,
    required this.onPress,
    this.color,
    this.fontSize,
    this.style
  });
  final String title;
  final VoidCallback onPress;
  Color? color;
  double? fontSize;
  TextStyle? style;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () {
        onPress();
      },
      child: CustomText(
        title: title,
        style: style ?? StyleManager.getBoldStyle(
            color: color ?? ColorsManager.primary,
            fontSize: fontSize?.sp ?? 12.sp),
      ),
    );
  }
}
