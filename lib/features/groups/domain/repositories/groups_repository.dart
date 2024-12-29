import 'package:dartz/dartz.dart';
import 'package:internet_apps/features/auth/data/models/user_model.dart';
import 'package:internet_apps/features/groups/data/models/invitation_model.dart';
import 'package:internet_apps/features/groups/domain/entities/group.dart';

import '../../../../core/domain/error_handler/network_exceptions.dart';
import '../entities/group_respone.dart';

abstract class GroupsRepository {
  Future<Either<NetworkExceptions, GroupRespone>> createGroup(String name, String description);
  Future<Either<NetworkExceptions, List<Group>>> getAllGroups(int userId);
  Future<Either<NetworkExceptions, List<GroupRespone>>> getMyGroups();
  Future<Either<NetworkExceptions, List<UserModel>>> getMembers(int groupId);
  Future<Either<NetworkExceptions, Unit>> deleteGroup(int groupId);
  Future<Either<NetworkExceptions, Unit>> editGroup (int groupId,String name,String description);
  Future<Either<NetworkExceptions, Unit>> removeUser(int groupId,int userId);
  Future<Either<NetworkExceptions, List<InvitationModel>>> getInvitations(int userId);
  Future<Either<NetworkExceptions, List<UserModel>>> getAllUsers();
  Future<Either<NetworkExceptions, GroupRespone>> inviteUsers(List<int> usersIds,int groupId);
  Future<Either<NetworkExceptions, Unit>> invitationRespond(int isAccepted,int invitationId);
  Future<Either<NetworkExceptions, List<UserModel>>> searchUsers(String value);
  Future<Either<NetworkExceptions, List<GroupRespone>>> searchGroups(String value);
    Future<Either<NetworkExceptions, List<GroupRespone>>> adminGetAllGroups();










  



}
