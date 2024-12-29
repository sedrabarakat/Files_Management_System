// ignore_for_file: public_member_api_docs, sort_constructors_first, avoid_print
import 'package:dartz/dartz.dart';
import 'package:internet_apps/core/domain/error_handler/network_exceptions.dart';
import 'package:internet_apps/features/auth/data/models/user_model.dart';
import 'package:internet_apps/features/groups/data/datasources/group_remote_data.dart';
import 'package:internet_apps/features/groups/data/models/group_model.dart';
import 'package:internet_apps/features/groups/data/models/group_response_model.dart';
import 'package:internet_apps/features/groups/domain/entities/group.dart';
import 'package:internet_apps/features/groups/domain/entities/group_respone.dart';
import 'package:internet_apps/features/groups/domain/repositories/groups_repository.dart';
import '../../../../core/data/models/base_model.dart';
import '../../../../core/domain/network/network_info.dart';
import '../models/invitation_model.dart';

class GroupsRepositoryImp implements GroupsRepository {
  GroupRemoteData groupRemoteData;
  NetworkInfo networkInfo;
  GroupsRepositoryImp({
    required this.groupRemoteData,
    required this.networkInfo,
  });

  @override
  Future<Either<NetworkExceptions, GroupRespone>> createGroup(
      String name, String description) async {
    if (await networkInfo.isConnected) {
      try {
        final result = await groupRemoteData.createGroup(name, description);
        final group = GroupResponseModel.fromMap(result.data);
        print('rihjt');
        return Right(group);
      } catch (e) {
        print('left');
        print(e.toString());
        return Left(NetworkExceptions.getException(e));
      }
    } else {
      return const Left(NetworkExceptions.noInternetConnection());
    }
  }

  @override
  Future<Either<NetworkExceptions, List<Group>>> getAllGroups(
      int userId) async {
    if (await networkInfo.isConnected) {
      try {
        List<Group> groupList = [];
        BaseModel baseModel = await groupRemoteData.getAllGroups(userId);
        for (int i = 0; i < baseModel.data.length; i++) {
          groupList.add(GroupModel.fromMap(baseModel.data[i]));
        }
        return Right(groupList);
      } catch (e) {
        return Left(NetworkExceptions.getException(e));
      }
    } else {
      return const Left(NetworkExceptions.noInternetConnection());
    }
  }

  @override
  Future<Either<NetworkExceptions, List<UserModel>>> getMembers(
      int groupId) async {
    if (await networkInfo.isConnected) {
      try {
        final BaseModel baseModel =
            await groupRemoteData.getGroupMembers(groupId);
        List<UserModel> users = List.generate(baseModel.data.length,
            (index) => UserModel.fromJson(baseModel.data[index]));
        print("repo right");
        return Right(users);
      } catch (e) {
        print("repo left");
        return Left(NetworkExceptions.getException(e));
      }
    } else {
      return const Left(NetworkExceptions.noInternetConnection());
    }
  }

  @override
  Future<Either<NetworkExceptions, Unit>> deleteGroup(int groupId) async {
    if (await networkInfo.isConnected) {
      try {
        final result = await groupRemoteData.deleteGroup(groupId);
        print("repo right");
        return Right(result);
      } catch (e) {
        print("repo left");
        return Left(NetworkExceptions.getException(e));
      }
    } else {
      return const Left(NetworkExceptions.noInternetConnection());
    }
  }

  @override
  Future<Either<NetworkExceptions, List<InvitationModel>>> getInvitations(
      int userId) async {
    if (await networkInfo.isConnected) {
      try {
        List<InvitationModel> groupList = [];
        BaseModel baseModel = await groupRemoteData.getInvitations(userId);
        for (int i = 0; i < baseModel.data.length; i++) {
          groupList.add(InvitationModel.fromMap(baseModel.data[i]));
        }
        print('right repo');
        print(groupList);
        return Right(groupList);
      } catch (e) {
        print('left repo');
        print(e.toString());

        return Left(NetworkExceptions.getException(e));
      }
    } else {
      return const Left(NetworkExceptions.noInternetConnection());
    }
  }

  @override
  Future<Either<NetworkExceptions, List<GroupResponseModel>>>
      getMyGroups() async {
    if (await networkInfo.isConnected) {
      try {
        List<GroupResponseModel> groupList = [];
        BaseModel baseModel = await groupRemoteData.getMyGroup();

        for (int i = 0; i < baseModel.data.length; i++) {
          groupList.add(GroupResponseModel.fromMap(baseModel.data[i]));
        }
        return Right(groupList);
      } catch (e) {
        print("left repo");
        print(e.toString());
        return Left(NetworkExceptions.getException(e));
      }
    } else {
      return const Left(NetworkExceptions.noInternetConnection());
    }
  }

  @override
  Future<Either<NetworkExceptions, List<UserModel>>> getAllUsers() async {
    if (await networkInfo.isConnected) {
      try {
        List<UserModel> usersList = [];
        BaseModel baseModel = await groupRemoteData.getAllUsers();
        for (int i = 0; i < baseModel.data.length; i++) {
          usersList.add(UserModel.fromJson(baseModel.data[i]));
        }
        return Right(usersList);
      } catch (e) {
        print("left repo");
        print(e.toString());
        return Left(NetworkExceptions.getException(e));
      }
    } else {
      return const Left(NetworkExceptions.noInternetConnection());
    }
  }

  @override
  Future<Either<NetworkExceptions, GroupResponseModel>> inviteUsers(
      List<int> usersIds, int groupId) async {
    if (await networkInfo.isConnected) {
      try {
        final result = await groupRemoteData.inviteusers(usersIds, groupId);
        final group = GroupResponseModel.fromMap(result.data);
        print('rihjt');
        return Right(group);
      } catch (e) {
        print('left');
        print(e.toString());
        return Left(NetworkExceptions.getException(e));
      }
    } else {
      return const Left(NetworkExceptions.noInternetConnection());
    }
  }

  @override
  Future<Either<NetworkExceptions, Unit>> invitationRespond(
      int isAccepted, int invitationId) async {
    if (await networkInfo.isConnected) {
      try {
        await groupRemoteData.invitationRespond(isAccepted, invitationId);
        print('rihjt');
        return const Right(unit);
      } catch (e) {
        print('left');
        print(e.toString());
        return Left(NetworkExceptions.getException(e));
      }
    } else {
      return const Left(NetworkExceptions.noInternetConnection());
    }
  }

  @override
  Future<Either<NetworkExceptions, Unit>> editGroup(
      int groupId, String name, String description) async {
    if (await networkInfo.isConnected) {
      try {
        await groupRemoteData.editName(groupId, name, description);

        return const Right(unit);
      } catch (e) {
        print('left');
        print(e.toString());
        return Left(NetworkExceptions.getException(e));
      }
    } else {
      return const Left(NetworkExceptions.noInternetConnection());
    }
  }

  @override
  Future<Either<NetworkExceptions, Unit>> removeUser(
      int groupId, int userId) async {
    if (await networkInfo.isConnected) {
      try {
        await groupRemoteData.removeUser(groupId, userId);

        return const Right(unit);
      } catch (e) {
        print('left');
        print(e.toString());
        return Left(NetworkExceptions.getException(e));
      }
    } else {
      return const Left(NetworkExceptions.noInternetConnection());
    }
  }

  @override
  Future<Either<NetworkExceptions, List<GroupRespone>>> searchGroups(
      String value) async {
    if (await networkInfo.isConnected) {
      try {
        List<GroupResponseModel> groupList = [];
        BaseModel baseModel = await groupRemoteData.searchGroups(value);
        for (int i = 0; i < baseModel.data.length; i++) {
          groupList.add(GroupResponseModel.fromMap(baseModel.data[i]));
        }
        return Right(groupList);
      } catch (e) {
        print('left');
        print(e.toString());
        return Left(NetworkExceptions.getException(e));
      }
    } else {
      return const Left(NetworkExceptions.noInternetConnection());
    }
  }

  @override
  Future<Either<NetworkExceptions, List<UserModel>>> searchUsers(
      String value) async {
    if (await networkInfo.isConnected) {
      try {
        List<UserModel> usersList = [];
        BaseModel baseModel = await groupRemoteData.searchUsers(value);
        for (int i = 0; i < baseModel.data.length; i++) {
          usersList.add(UserModel.fromJson(baseModel.data[i]));
        }
        return Right(usersList);
      } catch (e) {
        print('left');
        print(e.toString());
        return Left(NetworkExceptions.getException(e));
      }
    } else {
      return const Left(NetworkExceptions.noInternetConnection());
    }
  }

  @override
  Future<Either<NetworkExceptions, List<GroupRespone>>>
      adminGetAllGroups() async {
    if (await networkInfo.isConnected) {
      try {
        List<GroupResponseModel> groupList = [];
        BaseModel baseModel = await groupRemoteData.adminGetAllGroups();
        for (int i = 0; i < baseModel.data.length; i++) {
          groupList.add(GroupResponseModel.fromMap(baseModel.data[i]));
        }
        return Right(groupList);
      } catch (e) {
        return Left(NetworkExceptions.getException(e));
      }
    } else {
      return const Left(NetworkExceptions.noInternetConnection());
    }
  }
}
