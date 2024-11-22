import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:internet_apps/core/theme/colors.dart';
import '../widgets/base_drawer.dart';

// ignore: must_be_immutable
class BaseLayout extends StatelessWidget{

  StatefulNavigationShell navigationShell;

  BaseLayout({super.key,required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.basicBackground,
      body: Row(
        children: [
          baseDrawer(navigationShell: navigationShell),
          Expanded(child: navigationShell)
        ],
      ),
    );
  }
}