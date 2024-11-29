// ignore_for_file: public_member_api_docs, sort_constructors_first, avoid_print
import 'package:dartz/dartz.dart';
import 'package:internet_apps/core/data/models/base_model.dart';
import 'package:internet_apps/core/domain/api/api_config.dart';
import '../../../../core/domain/network/services/api_service.dart';

abstract class GroupRemoteData {
  Future<BaseModel> createGroup(String name, String discription);
  Future<BaseModel> getAllGroups(int userId);
  Future<BaseModel> getInvitations(int userId);
  Future<Unit> deleteGroup(int groupId);
  Future<BaseModel> getGroupMembers(int groupId);
  Future<BaseModel> getMyGroup();
  Future<BaseModel> inviteusers(List<int> usersIds, int groupIds);
  Future<BaseModel> getAllUsers();
}

class GroupRemoteDataImp implements GroupRemoteData {
  ApiServices apiServices;
  GroupRemoteDataImp({
    required this.apiServices,
  });

  @override
  Future<BaseModel> createGroup(String name, String discription) async {
    final response = await apiServices.post(
      ApiConfig.createGroup,
      body: {'name': name, 'description': discription},
    );
    return BaseModel(data: response['data']);
  }

  @override
  Future<BaseModel> getAllGroups(int userId) async {
    final response = await apiServices.get(ApiConfig.allGroups(userId));
    return BaseModel(data: response['data']);
  }

  @override
  Future<Unit> deleteGroup(int groupId) async {
    final response = await apiServices.delete(ApiConfig.deleteGroup(groupId));
    return response;
  }

  @override
  Future<BaseModel> getInvitations(int userId) async {
    final response = await apiServices.get(ApiConfig.getInvitations(userId));
    return BaseModel(data: response['data']);
  }

  @override
  Future<BaseModel> getMyGroup() async {
    final response = await apiServices.get(ApiConfig.myGroup);
    return BaseModel(data: response['data']);
  }
  @override
  Future<BaseModel> getAllUsers() async {
    final response = await apiServices.get(ApiConfig.allusers);
    return BaseModel(data: response['data']);
  }

  @override
  Future<BaseModel> getGroupMembers(int groupId) async {
    final response = await apiServices.get(ApiConfig.groupMembers(groupId));
    return BaseModel(data: response['data']);
  }

  @override
  Future<BaseModel> inviteusers(List<int> usersIds, int groupIds) async {
    final response = await apiServices.post(ApiConfig.inviteusers,
        body: {"user_ids": usersIds, "group_id": groupIds});
    return BaseModel(data: response['data']);
  }
}
