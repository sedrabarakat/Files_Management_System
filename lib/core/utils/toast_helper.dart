import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:internet_apps/core/utils/style_manager.dart';

import '../theme/colors.dart';

class ToastHelper{

  static notificationToast({
    required String title,
    required String body,
    String  ? data,
  }){
    return  BotToast.showNotification(
      backgroundColor: ColorsManager.primaryDark2,
      title: (_) => Text("$title",
        style: StyleManager.getMediumStyle(
            color: ColorsManager.primary
        ),),
      subtitle: (_) => Text("$body",
      style: StyleManager.getMediumStyle(
          color: ColorsManager.primary
      ),)
    );
  }


}