import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:internet_apps/core/helpers/responsive_helper.dart';
import 'package:internet_apps/core/theme/colors.dart';
import '../widgets/base_appbar.dart';
import '../widgets/base_drawer.dart';

class BaseLayout extends StatelessWidget {
  StatefulNavigationShell navigationShell;

  BaseLayout({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return ResponsiveHelper.isDesktop(context)
        ? Scaffold(
            backgroundColor: ColorsManager.basicBackground,
            appBar: baseAppBar(context: context),
            body: Row(
              children: [
                baseDrawer(navigationShell: navigationShell, context: context),
                Expanded(child: navigationShell)
              ],
            ),
          )
        : Scaffold(
            backgroundColor: ColorsManager.basicBackground,
            appBar: baseAppBar(context: context),
            drawer:
                baseDrawer(navigationShell: navigationShell, context: context),
            body: navigationShell,
          );
  }
}
