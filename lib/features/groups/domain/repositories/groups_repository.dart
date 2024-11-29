import 'package:dartz/dartz.dart';
import 'package:internet_apps/features/auth/data/models/user_model.dart';
import 'package:internet_apps/features/groups/domain/entities/group.dart';

import '../../../../core/domain/error_handler/network_exceptions.dart';

abstract class GroupsRepository {
  Future<Either<NetworkExceptions, Group>> createGroup(String name, String description);
  Future<Either<NetworkExceptions, List<Group>>> getAllGroups(int userId);
 // Future<Either<NetworkExceptions, List<Group>>> getMyGroups(int userId);
  Future<Either<NetworkExceptions, List<UserModel>>> getMembers(int groupId);
  Future<Either<NetworkExceptions, Group>> addUsers(int groupId,List<int> usersIds);
  Future<Either<NetworkExceptions, Unit>> deleteGroup(int groupId);
    Future<Either<NetworkExceptions, List<Group>>> getInvitations(int userId);



}
