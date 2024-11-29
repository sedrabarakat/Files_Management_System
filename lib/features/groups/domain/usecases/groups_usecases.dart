// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dartz/dartz.dart';
import 'package:internet_apps/features/groups/domain/repositories/groups_repository.dart';
import '../../../../core/domain/error_handler/network_exceptions.dart';
import '../../../auth/data/models/user_model.dart';
import '../entities/group.dart';

class GetGroupsUseCases {
  GroupsRepository groupsRepository;
  GetGroupsUseCases(this.groupsRepository);

  Future<Either<NetworkExceptions, Group>> addGroupUseCase(
      int groupId, List<int> usersIds) {
    return groupsRepository.addUsers(groupId, usersIds);
  }

  Future<Either<NetworkExceptions, Group>> createGroupUseCase(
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

  Future<Either<NetworkExceptions, List<Group>>> getInvitations(int userId) {
    return groupsRepository.getInvitations(userId);
  }
}
