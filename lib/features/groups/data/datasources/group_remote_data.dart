// ignore_for_file: public_member_api_docs, sort_constructors_first, avoid_print
import 'package:dartz/dartz.dart';
import 'package:internet_apps/core/data/models/base_model.dart';
import 'package:internet_apps/core/domain/api/api_config.dart';
import '../../../../core/domain/network/services/api_service.dart';

abstract class GroupRemoteData {
  Future<BaseModel> createGroup(String name, String discription);
  Future<BaseModel> getAllGroups(int userId);
  Future<BaseModel> getInvitations(int userId);
  Future<BaseModel> getMyGroup();
  Future<Unit> deleteGroup(int groupId);
  Future<Unit> removeUser(int groupId, int userId);
  Future<Unit> editName(int groupId, String name, String description);
  Future<BaseModel> getGroupMembers(int groupId);
  Future<BaseModel> inviteusers(List<int> usersIds, int groupId);
  Future<BaseModel> getAllUsers();
  Future<Unit> invitationRespond(int isAccepted, int invitationId);
  Future<BaseModel> searchGroups(String value);
  Future<BaseModel> searchUsers(String value);
  Future<BaseModel> adminGetAllGroups();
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
    await apiServices.delete(ApiConfig.deleteGroup(groupId));
    return unit;
  }

  @override
  Future<BaseModel> getInvitations(int userId) async {
    final response = await apiServices.get(ApiConfig.getInvitations(userId));
    return BaseModel(data: response['data']);
  }

  @override
  Future<BaseModel> getMyGroup() async {
    final response = await apiServices.get(ApiConfig.myGroup);
    print("object");
    print(response['data']);
    return BaseModel(data: response['data']);
  }

  @override
  Future<BaseModel> getAllUsers() async {
    final response = await apiServices.get(ApiConfig.allusers);
    return BaseModel(data: response['data']['data']);
  }

  @override
  Future<BaseModel> getGroupMembers(int groupId) async {
    final response = await apiServices.get(ApiConfig.groupMembers(groupId));
    return BaseModel(data: response['data']);
  }

  @override
  Future<BaseModel> inviteusers(List<int> usersIds, int groupId) async {
    final response = await apiServices.post(ApiConfig.inviteusers,
        body: {"user_ids": usersIds, "group_id": groupId});
    return BaseModel(data: response['data']);
  }

  @override
  Future<Unit> invitationRespond(int isAccepted, int invitationId) async {
    await apiServices.post(ApiConfig.invitationRespond,
        body: {"is_accepted": isAccepted, "invitation_id": invitationId});
    return unit;
  }

  @override
  Future<Unit> editName(int groupId, String name, String description) async {
    await apiServices.post(ApiConfig.editGroup(groupId),
        body: {"name": name, "description": description});
    return unit;
  }

  @override
  Future<Unit> removeUser(int groupId, int userId) async {
    await apiServices.delete(ApiConfig.removrUser(groupId, userId));
    return unit;
  }

  @override
  Future<BaseModel> searchGroups(String value) async {
    final response = await apiServices.get(ApiConfig.searchGroups(value));
    return BaseModel(data: response['data']);
  }

  @override
  Future<BaseModel> searchUsers(String value) async {
    final response = await apiServices.get(ApiConfig.searchUsers(value));
    return BaseModel(data: response['data']);
  }

  @override
  Future<BaseModel> adminGetAllGroups() async {
    final response = await apiServices.get(ApiConfig.adminAllGroup);
    return BaseModel(data: response['data']['data']);
  }
}
