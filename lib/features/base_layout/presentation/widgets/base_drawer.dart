import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:internet_apps/core/theme/colors.dart';
import 'package:internet_apps/core/utils/style_manager.dart';

Widget baseDrawer({required StatefulNavigationShell navigationShell}) {
  return Drawer(
    elevation: 20,
    shadowColor: ColorsManager.primary,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.zero,
    ),
    backgroundColor: ColorsManager.white,
    child: ListView(
      children: [
        SizedBox(
          height: 200.h,
        ),
        drawerCell(
          spIndex: 0,
          title: "Home",
          icon: CupertinoIcons.house_fill,
          navigationShell: navigationShell,
        ),
        drawerCell(
          
          spIndex: 1,
          title: "Groups",
          icon: CupertinoIcons.group,
          navigationShell: navigationShell,
        ),
      ],
    ),
  );
}

Widget drawerCell(
    {required StatefulNavigationShell navigationShell,
    required int spIndex,
    required String title,
    required IconData icon,
    double radius = 30}) {
  int index = navigationShell.currentIndex;
  bool selected=spIndex==index;
  return Padding(
    padding: EdgeInsets.symmetric(horizontal:10.w,vertical: 2.h),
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
        style: StyleManager.getMediumStyle(
            color: selected ? ColorsManager.white: ColorsManager.primary, fontSize: 15.sp),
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
