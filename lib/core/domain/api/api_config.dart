class ApiConfig {
  static const String baseUrl = 'http://127.0.0.1:8000/api/';

  //customer
  static const String login = 'login';
  static const String register = 'signup';
  static const createGroup = '${baseUrl}groups/create';
  static String allGroups(int userId) => '${baseUrl}groups/user/$userId';
  static String deleteGroup(int groupId) => '${baseUrl}groups/$groupId';
  static String groupMembers(int groupId) => '${baseUrl}groups/$groupId/users';
}
