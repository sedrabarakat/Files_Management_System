import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:internet_apps/core/data/data_sources/local.dart';
import 'package:internet_apps/core/domain/network/dio_services/dio_helper.dart';
import 'package:internet_apps/core/helpers/responsive_helper.dart';
import '../../../../core/helpers/dimensions_helper.dart';
import '../../../../core/routing/web_router.dart';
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
          if (!ResponsiveHelper.isDesktop(context))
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
            "file_matrix".tr(),
            style: StyleManager.mediumLobsterStyle(context: context),
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(
            width: DimensionsHelper.widthPercentage(context, 1),
          ),
          const Icon(
            Icons.folder_copy,
            color: ColorsManager.white,
          ),
        ],
      ),
    ),
    actions: [
      IconButton(
          onPressed: () {},
          icon: const Icon(
            Icons.notifications,
            color: ColorsManager.white,
          )),
      SizedBox(width: DimensionsHelper.widthPercentage(context, 0.5)),
      barMenu(context: context),
      SizedBox(width: DimensionsHelper.widthPercentage(context, 0.5)),
      /*Container(
        height: DimensionsHelper.heightPercentage(context, 4),
        decoration: BoxDecorationManager.circularShape(),
        child: Image.asset(AssetManager.userAsset,fit: BoxFit.contain,),
      ),*/
    ],
  );
}

Widget barMenu({required BuildContext context}) {
  return PopupMenuButton(
      constraints: BoxConstraints(
          minHeight: DimensionsHelper.heightPercentage(context, 30),
          minWidth: DimensionsHelper.widthPercentage(context, 15)),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(30),
      ),
      color: ColorsManager.white,
      itemBuilder: (ctx) => [
            PopupMenuItem(
                enabled: false,
                child: Row(
                  children: [
                    const Icon(
                      Icons.language,
                      color: ColorsManager.black,
                    ),
                    SizedBox(
                        width: DimensionsHelper.widthPercentage(context, 1)),
                    Text(
                      "language_settings".tr(),
                      style: StyleManager.mediumPoppinsStyle(
                          context: context, color: ColorsManager.black),
                    ),
                  ],
                )),
            PopupMenuItem(
              onTap: () {
                context.setLocale(const Locale('en'));
                DioHelper.setLanguage(lang: "Eng");
              },
              child: Text("english".tr(),
                  style: StyleManager.regularPoppinsStyle(
                      context: context, color: Colors.black)),
            ),
            PopupMenuItem(
              onTap: () {
                context.setLocale(const Locale('ar'));
                DioHelper.setLanguage(lang: "ar");
              },
              child: Text("arabic".tr(),
                  style: StyleManager.regularPoppinsStyle(
                      context: context, color: Colors.black)),
            ),
            PopupMenuItem(
                enabled: false,
                child: Row(
                  children: [
                    Text(
                      "theme".tr(),
                      style: StyleManager.mediumPoppinsStyle(
                          context: context, color: ColorsManager.black),
                    ),
                    const Expanded(child: SizedBox()),
                    const DarkLightToggleWidget()
                  ],
                )),
            PopupMenuItem(
              enabled: false,
              height: DimensionsHelper.heightPercentage(context, 2),
              child: customDivider(context: context, verticalPadding: 0),
            ),
            PopupMenuItem(
                child: Row(
              children: [
                IconButton(
                    icon: Icon(
                      Icons.logout,
                      color: ColorsManager.black,
                    ),
                    onPressed: () {
                      print("logout");
                      HiveService.authBox!.delete('token');
                      GoRouter.of(context).pushReplacement(WebRouter.kLogin);
                    }),
                SizedBox(width: DimensionsHelper.widthPercentage(context, 1)),
                Text(
                  "logout".tr(),
                  style: StyleManager.mediumLobsterStyle(
                      context: context, color: Colors.black),
                ),
              ],
            )),
          ]);
}
