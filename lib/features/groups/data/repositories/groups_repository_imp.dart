// ignore_for_file: public_member_api_docs, sort_constructors_first, avoid_print
import 'package:dartz/dartz.dart';
import 'package:internet_apps/core/domain/error_handler/network_exceptions.dart';
import 'package:internet_apps/features/auth/data/models/user_model.dart';
import 'package:internet_apps/features/groups/data/datasources/group_remote_data.dart';
import 'package:internet_apps/features/groups/data/models/group_model.dart';
import 'package:internet_apps/features/groups/domain/entities/group.dart';
import 'package:internet_apps/features/groups/domain/repositories/groups_repository.dart';
import '../../../../core/data/models/base_model.dart';
import '../../../../core/domain/network/network_info.dart';

class GroupsRepositoryImp implements GroupsRepository {
  GroupRemoteData groupRemoteData;
  NetworkInfo networkInfo;
  GroupsRepositoryImp({
    required this.groupRemoteData,
    required this.networkInfo,
  });

  @override
  Future<Either<NetworkExceptions, Group>> createGroup(
      String name, String description) async {
    if (await networkInfo.isConnected) {
      try {
        final result = await groupRemoteData.createGroup(name, description);
        final group = GroupModel.fromMap(result.data);
        return Right(group);
      } catch (e) {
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
        final BaseModel baseModel = await groupRemoteData.getGroupMembers(groupId);
        List<UserModel> users =List.generate(baseModel.data.length, (index)=> UserModel.fromJson(baseModel.data[index]));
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
  Future<Either<NetworkExceptions, List<Group>>> getInvitations(int userId) async{
    if (await networkInfo.isConnected) {
      try {
        List<Group> groupList = [];
        BaseModel baseModel = await groupRemoteData.getInvitations(userId);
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
  Future<Either<NetworkExceptions, List<Group>>> getMyGroups() async {
    if (await networkInfo.isConnected) {
      try {
        List<Group> groupList = [];
        BaseModel baseModel = await groupRemoteData.getMyGroup();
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
}
