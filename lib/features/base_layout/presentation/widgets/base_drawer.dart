import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:internet_apps/core/theme/colors.dart';
import 'package:internet_apps/core/utils/style_manager.dart';

import '../../../../core/helpers/dimensions_helper.dart';
import '../../../../core/utils/asset_manager.dart';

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
          title: "home".tr(),
          icon: CupertinoIcons.house_fill,
          navigationShell: navigationShell,
        ),
        drawerCell(
          context: context,
          spIndex: 1,
          title: "groups".tr(),
          icon: CupertinoIcons.group,
          navigationShell: navigationShell,
        ),
       /* drawerCell(
          context: context,
          spIndex: 2,
          title: "files".tr(),
          icon: CupertinoIcons.folder_fill,
          navigationShell: navigationShell,
        ),*/
        drawerCell(
          context: context,
          spIndex: 2,
          title: "reports".tr(),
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
  final isDarkMode = Theme.of(context).brightness == Brightness.dark;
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
            color: selected ? ColorsManager.white: (isDarkMode)? ColorsManager.black:ColorsManager.primary,
        ),
      ),
      selected: selected,
      leading: Icon(icon,color: selected ? ColorsManager.white :ColorsManager.primary,),
      horizontalTitleGap: 40,
    ),
  );
}
