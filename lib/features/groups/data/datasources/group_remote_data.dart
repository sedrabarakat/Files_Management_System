// ignore_for_file: public_member_api_docs, sort_constructors_first, avoid_print
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:internet_apps/core/domain/api/api_config.dart';
import 'package:internet_apps/core/domain/error_handler/network_exceptions.dart';
import 'package:internet_apps/core/locator/locator.dart';
import 'package:internet_apps/features/auth/data/models/user_model.dart';
import 'package:internet_apps/features/groups/data/models/group_model.dart';
import '../../../../core/domain/network/services/api_service.dart';
import '../../../../core/domain/network/services/dio_client.dart';

abstract class GroupRemoteData {
  Future<GroupModel> createGroup(String name, String discription);
  Future<List<GroupModel>> getAllGroups(int userId);
  Future<Unit> deleteGroup(int groupId);
  Future<List<UserModel>> getGroupMembers(int groupId);
}

class GroupRemoteDataImp implements GroupRemoteData {
  ApiServices apiServices;
  GroupRemoteDataImp({
    required this.apiServices,
  });

  @override
  Future<GroupModel> createGroup(String name, String discription) async {
    final response = await getIt<DioClient>().post(
      ApiConfig.createGroup,
      data: {'name': name, 'description': discription},
    );
    print(response.data);
    return GroupModel.fromMap(response.data['data']);
  }

  @override
  Future<List<GroupModel>> getAllGroups(int userId) async {
    try {
      var response = await getIt<DioClient>().get(
        'http://127.0.0.1:8000/api/groups/user/$userId',
      );
      if (response.statusCode == 200) {
        List<dynamic> body = response.data['data'];
        List<GroupModel> groups = body.map((item) {
          return GroupModel.fromMap(item);
        }).toList();
        return groups;
      } else {
        throw NetworkExceptions.getAllNetworkExceptions();
      }
    } on DioException catch (e) {
      print('DioException: ${e.message}');
      throw Exception(e.toString());
    }
  }

  // @override
  // Future<List<GroupModel>> getAllGroups(int userId) async {
  //   var response = await apiServices.get(
  //     'http://127.0.0.1:8000/api/groups/user/1',

  //     options: Options(headers: {
  //      'Content-Type': 'application/json',
  //             'Accept': 'application/json',
  //     "Authorization": "Bearer $token"})
  //   );
  //   print(response.statusCode);
  //   if (response.statusCode == 200) {
  //     List<dynamic> body = response.data['data'];
  //     List<GroupModel> groups = body.map((item) {
  //       return GroupModel.fromMap(item);
  //     }).toList();
  //     return groups;
  //   } else {
  //     throw Exception(response.data['message'] ?? 'Unknown error occurred');
  //   }
  // }

  @override
  Future<Unit> deleteGroup(int groupId) async {
    try {
      var response = await getIt<DioClient>().delete(
          'http://127.0.0.1:8000/api/groups/$groupId',
          options: Options(headers: {"Authorization": "Bearer $token"}));

      print(response.data);
      if (response.statusCode == 200) {
        print(response.data['message']);
        return unit;
      } else {
        throw Exception(response.data['message'] ?? 'Unknown error occurred');
      }
    } on DioException catch (e) {
      print('DioException: ${e.message}');
      throw Exception(e.toString());
    }
  }

  @override
  Future<List<UserModel>> getGroupMembers(int groupId) async {
    try {
      var response =
          await getIt<DioClient>().get(ApiConfig.groupMembers(groupId),
              options: Options(
                headers: {"Authorization": "Bearer $token"},
              ));
      if (response.statusCode == 200) {
        List<dynamic> body = response.data['data'];
        List<UserModel> users = body.map((item) {
          return UserModel.fromJson(item);
        }).toList();
        return users;
      } else {
        throw Exception(response.data['message'] ?? 'Unknown error occurred');
      }
    } on DioException catch (e) {
      print('DioException: ${e.message}');
      throw Exception(e.toString());
    }
  }
}
