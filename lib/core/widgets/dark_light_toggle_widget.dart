import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:internet_apps/core/helpers/dimensions_helper.dart';
import 'package:internet_apps/core/theme/colors.dart';

class DarkLightToggleWidget extends StatefulWidget {
  const DarkLightToggleWidget({super.key});

  @override
  State<StatefulWidget> createState() =>_DarkLightToggleWidget();
}

class _DarkLightToggleWidget extends State<DarkLightToggleWidget>{

  bool status = false;

  @override
  Widget build(BuildContext context) {
    return FlutterSwitch(
        width: DimensionsHelper.widthPercentage(context, 5),
        height:DimensionsHelper.heightPercentage(context, 4),
        valueFontSize: DimensionsHelper.fontSize(context, 1),
        activeColor: ColorsManager.primary,
        inactiveColor: ColorsManager.gray,
        inactiveIcon: Icon(CupertinoIcons.moon_fill,color: ColorsManager.black,),
        activeIcon:   Icon(Icons.sunny,color: ColorsManager.yellow,),
        inactiveText: "Dark",
        activeText: "Light",
        toggleSize: 45.0,
        value: status,
        borderRadius: 30.0,
        padding: 8.0,
        showOnOff: true,
        onToggle: (val) {
      setState(() {
        status = val;
      });
  });
  }

}