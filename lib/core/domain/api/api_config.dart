class ApiConfig {

  static const String baseUrl = 'http://127.0.0.1:8000/api/';
  static const String groups= 'groups/';
  static const String files= 'files/';

  //customer
  static const String login =    '${baseUrl}login';
  static const String register = '${baseUrl}signup';


  //files
  static const String getGroupFiles = '$baseUrl$files$groups';//
  static const String getFile = '$baseUrl$files'; //id
  static const String saveFile = '$baseUrl${files}save';
  static const String deleteFile = '$baseUrl$files'; //id
  static const String downloadFile = '$baseUrl${files}download/';
  static const String checkInFile = '$baseUrl${files}checkIn';


}
