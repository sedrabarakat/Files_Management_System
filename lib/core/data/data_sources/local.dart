import 'package:hive_flutter/adapters.dart';



class HiveService{
  static Box? Auth_Box;
  static Box? userBox;


  static Future<void>initilized() async {
    Auth_Box = await Hive.openBox('AuthBox');
    //todo make user adapter
    userBox = await Hive.openBox('userBox');
    userBox!.put("mood", true);






  }







}
