// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../theme/colors.dart';
import '../../utils/style_manager.dart';

class CustomText extends StatelessWidget {
  CustomText({super.key, required this.title, this.style, this.maxLines = 1});
  final String title;
  TextStyle? style;
  int? maxLines;

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: style ?? StyleManager.getBoldStyle(color: ColorsManager.black, fontSize: 30.sp),
      maxLines: maxLines,
      overflow: TextOverflow.ellipsis,
    );
  }
}
