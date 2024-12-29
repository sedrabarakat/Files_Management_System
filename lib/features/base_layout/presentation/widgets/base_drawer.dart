import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:internet_apps/core/routing/web_router.dart';
import 'package:internet_apps/core/theme/colors.dart';
import 'package:internet_apps/core/utils/style_manager.dart';
import 'package:internet_apps/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:internet_apps/features/auth/presentation/bloc/auth_event.dart';

import '../../../../core/helpers/dimensions_helper.dart';
import '../../../../core/utils/asset_manager.dart';
import '../../../../core/widgets/custom_divider.dart';

Widget baseDrawer({required StatefulNavigationShell navigationShell,
required BuildContext context}) {
  final isDarkMode = Theme.of(context).brightness == Brightness.dark;
  return Drawer(
    elevation: 20,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.zero,
    ),
    child: ListView(
      padding:  EdgeInsets.symmetric(
        horizontal: DimensionsHelper.widthPercentage(context, 0.7),
        vertical:   DimensionsHelper.heightPercentage(context, 0.3),),
      children: [
        SizedBox(height:  DimensionsHelper.heightPercentage(context, 30)),
        //Image.asset(AssetManager.drawerAsset),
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
        SizedBox(
          height:  DimensionsHelper.heightPercentage(context, 38)
        ),
        customDivider(context: context,verticalPadding: 0),
        SizedBox(height:  DimensionsHelper.heightPercentage(context, 3)),
        InkWell(
          onTap: (){
            AuthBloc.get(context).add(LogoutEvent());
            GoRouter.of(context).go(WebRouter.kLogin);
          },
          child: Row(
            children: [
               Icon(Icons.logout,color: isDarkMode ? ColorsManager.white : ColorsManager.primary,),
              SizedBox(width: DimensionsHelper.widthPercentage(context, 1)),
              Text("logout".tr(),
                style: StyleManager.mediumLobsterStyle(context: context,
                    color: isDarkMode ? ColorsManager.white : Colors.black),),
            ],
          ),
        )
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
  return ListTile(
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
          color: selected ? ColorsManager.white: (isDarkMode)? ColorsManager.white:ColorsManager.primary,
      ),
    ),
    selected: selected,
    leading: Icon(icon,
        color: selected ? ColorsManager.white: (isDarkMode)? ColorsManager.white:ColorsManager.primary),
    horizontalTitleGap: 40,
  );
}
