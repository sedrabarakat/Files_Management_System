class ApiConfig {

  static const String baseUrl = 'http://127.0.0.1:8001/api/';
  static const String groups='groups/';
  static const String files='files/';

  //user
  static const String login = '${baseUrl}login';
  static const String register = '${baseUrl}signup';
  static const String logout=    '${baseUrl}logout';
  static const String setFcm='${baseUrl}updateFcmToken';

  //groups
  static const createGroup = '${baseUrl}groups/create';
  static String allGroups(int userId) => '${baseUrl}groups/user/$userId';
  static String deleteGroup(int groupId) => '${baseUrl}groups/$groupId';
  static String groupMembers(int groupId) => '${baseUrl}groups/$groupId/users';
  static String getInvitations(int userId) =>'${baseUrl}groups/invitations/$userId';
  static const myGroup = '${baseUrl}groups/getMyGroups';
    static const adminAllGroup = '${baseUrl}groups/all';
  static const inviteusers = '${baseUrl}groups/invitations';
  static const allusers = '${baseUrl}users/all';
  static const invitationRespond = '${baseUrl}groups/invitation/respond';
  static  removrUser(int groupId,int userId)=> '${baseUrl}groups/$groupId/users/$userId';
  static searchGroups (String value) => '${baseUrl}groups/search?value=$value';
  static searchUsers(String value) => '${baseUrl}users/search?value=$value';
  static editGroup(int groupId)=> '${baseUrl}groups/editgroup/$groupId';



  //files
/*  static const String getGroupFiles = '$baseUrl$files$groups';
  static const String getFile = '$baseUrl$files';
  static const String searchFile='$baseUrl${files}search';*/

  static const String indexFile='$baseUrl${files}index';
  static const String saveFile = '$baseUrl${files}save';
  static const String deleteFile = '$baseUrl$files'; //id
  static const String downloadFile = '$baseUrl${files}download/';
  static const String checkInFile = '$baseUrl${files}checkIn';
  static const String getFilesDiff='$baseUrl${files}diff/';

  //reports
  static const String reports='${baseUrl}reports';

  static const String refreshToken = '${baseUrl}refresh-token';


}
