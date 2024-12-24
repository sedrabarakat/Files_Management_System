import 'package:easy_localization/easy_localization.dart';

class DateHelper{

  static String dateFormatYYMMDD({
    String ? pickedDate
}){
    if(pickedDate!=null){
      DateTime dateTime=DateTime.parse(pickedDate);
      String formattedDate = DateFormat('yyyy-MM-dd').format(dateTime);
      return formattedDate;
    }
     return pickedDate.toString();
    }


  static String dateFormatHHMMSS({
    String ? pickedDate
  }){
    if(pickedDate!=null){
      DateTime dateTime=DateTime.parse(pickedDate);
      String formattedDate = DateFormat().add_Hms().format(dateTime);
      return formattedDate;
    }
    return pickedDate.toString();
  }
}