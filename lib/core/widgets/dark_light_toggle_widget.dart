import 'package:animated_theme_switcher/animated_theme_switcher.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:internet_apps/core/data/data_sources/local.dart';
import 'package:internet_apps/core/helpers/dimensions_helper.dart';
import 'package:internet_apps/core/helpers/responsive_helper.dart';
import 'package:internet_apps/core/theme/colors.dart';

import '../theme/web_theme.dart';

class DarkLightToggleWidget extends StatefulWidget {
  const DarkLightToggleWidget({super.key});

  @override
  State<StatefulWidget> createState() => _DarkLightToggleWidget();
}

class _DarkLightToggleWidget extends State<DarkLightToggleWidget> {
  bool status = HiveService.authBox!.get('mood');

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: ThemeSwitcher(
          builder: (context) => FlutterSwitch(
              width: (ResponsiveHelper.isDesktop(context)) ? DimensionsHelper.widthPercentage(context, 5) :DimensionsHelper.widthPercentage(context, 10),
              height: DimensionsHelper.heightPercentage(context, 4),
              valueFontSize: DimensionsHelper.fontSize(context, 1),
              activeColor: ColorsManager.primary,
              inactiveColor: ColorsManager.gray,
              inactiveIcon: const Icon(
                CupertinoIcons.moon_fill,
                color: ColorsManager.black,
              ),
              activeIcon: const Icon(
                Icons.sunny,
                color: ColorsManager.yellow,
              ),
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
                HiveService.authBox!.put("mood", val);
                ThemeSwitcher.of(context).changeTheme(
                    theme: (val == false)
                        ? WebTheme.darkTheme(context)
                        : WebTheme.lightTheme(context),
                    isReversed: false // default: false
                    );
              })),
    );
  }
}
