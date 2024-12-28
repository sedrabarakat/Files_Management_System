import 'package:hive_flutter/adapters.dart';

import '../../../features/auth/data/models/user_model.dart';



class HiveService{
  static Box? authBox;
  static Box<UserModel>? userBox;


  static Future<void>initilized() async {
    authBox = await Hive.openBox('AuthBox');
    Hive.registerAdapter(UserModelAdapter());
    userBox = await Hive.openBox<UserModel>('userBox');


    authBox!.put("mood", true);


  }


  static clearHiveData()async{
    authBox!.clear();
    userBox!.clear();
  }







}
