import 'package:bloc/bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:internet_apps/core/helpers/notification_helper/notification_helper.dart';
import 'app.dart';
import 'core/bloc/bloc_observer.dart';
import 'core/data/data_sources/local.dart';
import 'core/locator/locator.dart';
import 'firebase_options.dart';

void main()async {
  WidgetsFlutterBinding.ensureInitialized();

  await locatorSetUp();

  await Hive.initFlutter();
  await HiveService.initilized();
  await EasyLocalization.ensureInitialized();
  Bloc.observer = MyBlocObserver();


  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  NotificationService.initNotification();
  NotificationService.getInstance().setupFirebaseMessagingListeners();


  runApp(const MyApp());
}








