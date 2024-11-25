import 'package:animated_theme_switcher/animated_theme_switcher.dart';
import 'package:flutter/material.dart';
import 'package:internet_apps/core/domain/network/dio_services/dio_helper.dart';
import 'package:internet_apps/core/helpers/responsive_helper.dart';
import 'package:internet_apps/core/utils/asset_manager.dart';
import 'package:internet_apps/core/utils/box_decoration_manager.dart';
import 'package:internet_apps/core/widgets/custom_dropdown.dart';
import '../../../../core/helpers/dimensions_helper.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/utils/style_manager.dart';
import '../../../../core/widgets/custom_divider.dart';
import '../../../../core/widgets/dark_light_toggle_widget.dart';

AppBar baseAppBar({required BuildContext context}) {
  return AppBar(
    leadingWidth: DimensionsHelper.widthPercentage(context, 65),
    leading: Builder(
      builder: (context) => Row(
        children: [
          if (ResponsiveHelper.isMobile(context))
            IconButton(
                onPressed: () {
                  Scaffold.of(context).openDrawer();
                },
                icon: const Icon(
                  Icons.menu,
                  color: ColorsManager.white,
                )),
          SizedBox(
            width: DimensionsHelper.widthPercentage(context, 3),
          ),
          Text(
            "File Matrix",
            style: StyleManager.mediumLobsterStyle(context: context),
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(
            width: DimensionsHelper.widthPercentage(context, 1),
          ),
          Icon(
            Icons.folder_copy,
            color: ColorsManager.white,
          ),
        ],
      ),
    ),
    actions: [
      IconButton(
          onPressed: () {},
          icon: Icon(
            Icons.notifications,
            color: ColorsManager.white,
          )),
      SizedBox(width: DimensionsHelper.widthPercentage(context, 0.5)),
      barMenu(context: context),
      // IconButton(onPressed: (){}, icon: Icon(Icons.keyboard_arrow_down,color: ColorsManager.white,)),
      SizedBox(width: DimensionsHelper.widthPercentage(context, 0.5)),
      /*Container(
        height: DimensionsHelper.heightPercentage(context, 4),
        decoration: BoxDecorationManager.circularShape(),
        child: Image.asset(AssetManager.userAsset,fit: BoxFit.contain,),
      ),*/
      SizedBox(width: DimensionsHelper.widthPercentage(context, 1)),
    ],
  );
}

Widget barMenu({
  required BuildContext context
}){
  return PopupMenuButton(
      constraints: BoxConstraints(
          minHeight: DimensionsHelper.heightPercentage(context, 30),
          minWidth: DimensionsHelper.widthPercentage(context, 15)
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30),
      ),
      itemBuilder: (context) => [
        PopupMenuItem(
          enabled: false,
          child: Row(
            children: [
              Icon(Icons.language,color: ColorsManager.black,),
              SizedBox(width: DimensionsHelper.widthPercentage(context, 1)),
              Text("Language Settings",style: StyleManager.mediumPoppinsStyle(context: context,
                  color: ColorsManager.black),),
            ],
          )
        ),
        PopupMenuItem(
          onTap: (){
            DioHelper.setLanguage(lang: "Eng");
          },
          child: Text("English"),
        ),
        PopupMenuItem(
          onTap: (){
            DioHelper.setLanguage(lang: "ar");
          },
          child: Text("Arabic"),
        ),
        PopupMenuItem(
          enabled: false,
          child: Row(
            children: [
              Text("Mode",style: StyleManager.mediumPoppinsStyle(context: context,
                  color: ColorsManager.black),),
              Expanded(child: SizedBox()),
              DarkLightToggleWidget()
            ],
          )
        ),
        PopupMenuItem(
          enabled: false,
          height: DimensionsHelper.heightPercentage(context, 2),
          child: customDivider(context: context,verticalPadding: 0),
        ),
        PopupMenuItem(
          child:Row(
            children: [
              Icon(Icons.logout,color: ColorsManager.black,),
              SizedBox(width: DimensionsHelper.widthPercentage(context, 1)),
              Text("Logout"),
            ],
          )
        ),
      ]);
}
