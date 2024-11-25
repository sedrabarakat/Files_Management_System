import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:internet_apps/core/helpers/dimensions_helper.dart';
import 'package:internet_apps/core/theme/colors.dart';
import 'package:internet_apps/core/utils/asset_manager.dart';
import 'package:internet_apps/core/utils/style_manager.dart';
import 'package:internet_apps/core/widgets/custom_elevated_button.dart';

Widget baseDrawer({required StatefulNavigationShell navigationShell,
required BuildContext context}) {
  return Drawer(
    elevation: 20,
    shadowColor: ColorsManager.primary,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.zero,
    ),
    backgroundColor: ColorsManager.white,
    child: ListView(
      children: [
        Image.asset(AssetManager.drawerAsset),
        drawerCell(
          context: context,
          spIndex: 0,
          title: "Home",
          icon: CupertinoIcons.house_fill,
          navigationShell: navigationShell,
        ),
        drawerCell(
          context: context,
          spIndex: 1,
          title: "Groups",
          icon: CupertinoIcons.group,
          navigationShell: navigationShell,
        ),
        drawerCell(
          context: context,
          spIndex: 2,
          title: "Reports",
          icon: Icons.file_copy_rounded,
          navigationShell: navigationShell,
        ),
      ],
    ),
  );
}

Widget drawerCell(
    {required StatefulNavigationShell navigationShell,
      required BuildContext context,
    required int spIndex,
    required String title,
    required IconData icon,
    double radius = 30}) {
  int index = navigationShell.currentIndex;
  bool selected=spIndex==index;
  return Padding(
    padding: EdgeInsets.symmetric(
        horizontal: DimensionsHelper.widthPercentage(context, 0.7),
        vertical:   DimensionsHelper.heightPercentage(context, 0.3),
    ),
    child: ListTile(
      onTap: () {
        navigationShell.goBranch(spIndex,
            initialLocation: index == navigationShell.currentIndex);
      },
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(radius)),
      ),
      title: Text(
        title,
        style: StyleManager.mediumPoppinsStyle(
            context: context,
            color: selected ? ColorsManager.white: ColorsManager.primary,
        ),
      ),
      selected: selected,
      leading: Icon(icon,color: selected ? ColorsManager.white :ColorsManager.primary,),
      selectedColor: ColorsManager.primary,
      tileColor: ColorsManager.white,
      selectedTileColor: ColorsManager.primary,
      horizontalTitleGap: 40,
    ),
  );
}
