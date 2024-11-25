import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../theme/colors.dart';
import '../utils/style_manager.dart';

Widget textButtonRow({
  required BuildContext context,
  required String text,
  required String buttonText,
  VoidCallback ? press

}) {
  return Row(
    children: [
      Text(text, style: StyleManager.getBoldStyle(
          color: ColorsManager.black, fontSize: 16),),
      SizedBox(width: 190,),
      TextButton(onPressed: press ?? (){}, child:
      Text(buttonText,
        style: StyleManager.getMediumStyle(color: ColorsManager.black,
            fontSize: 15),),)
    ],
  );
}
