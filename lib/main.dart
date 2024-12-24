import 'package:bloc/bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'app.dart';
import 'core/bloc/bloc_observer.dart';
import 'core/data/data_sources/local.dart';
import 'core/locator/locator.dart';

void main()async {
  WidgetsFlutterBinding.ensureInitialized();
  /*await Firebase.initializeApp(
    options: const FirebaseOptions(
        apiKey: "AIzaSyCilejMKpGVXAN_DPGCOVXeAAxikmJZL7I",
        authDomain: "file-management-ce92a.firebaseapp.com",
        projectId: "file-management-ce92a",
        storageBucket: "file-management-ce92a.firebasestorage.app",
        messagingSenderId: "765092043440",
        appId: "1:765092043440:web:237acd2daf83cb7c5cf975",
        measurementId: "G-718GM2QT9F"
    )
  );*/
  await locatorSetUp();

  await Hive.initFlutter();
  await HiveService.initilized();
  await EasyLocalization.ensureInitialized();
  Bloc.observer = MyBlocObserver();

  runApp(const MyApp());
}
