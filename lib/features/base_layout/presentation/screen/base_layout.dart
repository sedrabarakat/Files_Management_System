import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:internet_apps/core/helpers/responsive_helper.dart';
import 'package:internet_apps/core/theme/colors.dart';
import 'package:internet_apps/core/utils/style_manager.dart';
import '../../../../core/helpers/dimensions_helper.dart';
import '../widgets/base_drawer.dart';

class BaseLayout extends StatelessWidget {

  StatefulNavigationShell navigationShell;

  BaseLayout({super.key,required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ColorsManager.basicBackground,
      appBar: AppBar(
        leadingWidth:  DimensionsHelper.widthPercentage(context, 20),
        leading: Row(
          children: [
            SizedBox(width: 30.w,),
            Icon(Icons.folder_copy,color: ColorsManager.white,),
            SizedBox(width: 10.w,),
            Text("File Matrix",style: StyleManager.mediumLobsterStyle(),)
          ],
        ),
      ),
      body: Row(
        children: [
          baseDrawer(navigationShell: navigationShell),
          Expanded(child: navigationShell)
        ],
      ),
    );
  }
}