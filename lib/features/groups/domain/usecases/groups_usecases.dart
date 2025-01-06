import 'package:dartz/dartz.dart';
import 'package:internet_apps/features/groups/domain/entities/group_respone.dart';
import 'package:internet_apps/features/groups/domain/repositories/groups_repository.dart';
import '../../../../core/domain/error_handler/network_exceptions.dart';
import '../../../auth/data/models/user_model.dart';
import '../../data/models/invitation_model.dart';
import '../entities/group.dart';

class GetGroupsUseCases {
  GroupsRepository groupsRepository;
  GetGroupsUseCases(this.groupsRepository);

  Future<Either<NetworkExceptions, GroupRespone>> createGroupUseCase(
      String name, String description) {
    return groupsRepository.createGroup(name, description);
  }

  Future<Either<NetworkExceptions, Unit>> deleteGroupUseCase(int groupId) {
    return groupsRepository.deleteGroup(groupId);
  }

  Future<Either<NetworkExceptions, List<UserModel>>> getMembersUseCase(
      int groupId) {
    return groupsRepository.getMembers(groupId);
  }

  Future<Either<NetworkExceptions, List<Group>>> getAllGroupsUseCase(
      int userId) {
    return groupsRepository.getAllGroups(userId);
  }

  Future<Either<NetworkExceptions, List<InvitationModel>>> getInvitations(
      int userId) {
    return groupsRepository.getInvitations(userId);
  }

  Future<Either<NetworkExceptions, List<GroupRespone>>> getMyGroup() {
    return groupsRepository.getMyGroups();
  }

  Future<Either<NetworkExceptions, List<UserModel>>> getAllUsers() {
    return groupsRepository.getAllUsers();
  }

  Future<Either<NetworkExceptions, GroupRespone>> inviteUsers(
      List<int> ids, int grouopId) {
    return groupsRepository.inviteUsers(ids, grouopId);
  }

  Future<Either<NetworkExceptions, Unit>> inviteRespond(
      int isAccepted, int invitationId) {
    return groupsRepository.invitationRespond(isAccepted, invitationId);
  }

  Future<Either<NetworkExceptions, Unit>> removeUser(int groupId, int userId) {
    return groupsRepository.removeUser(groupId, userId);
  }

  Future<Either<NetworkExceptions, List<UserModel>>> searchUsers(String value) {
    return groupsRepository.searchUsers(value);
  }

  Future<Either<NetworkExceptions, List<GroupRespone>>> searchGroups(
      String value) {
    return groupsRepository.searchGroups(value);
  }

  Future<Either<NetworkExceptions, Unit>> editGroup(
      int groupId, String name, String description) {
    return groupsRepository.editGroup(groupId, name, description);
  }
   Future<Either<NetworkExceptions, List<GroupRespone>>> adminGroups() {
    return groupsRepository.adminGetAllGroups();
  }
}
