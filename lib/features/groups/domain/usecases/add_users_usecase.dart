import 'package:dartz/dartz.dart';
import 'package:internet_apps/features/groups/domain/repositories/groups_repository.dart';

import '../../../../core/domain/error_handler/network_exceptions.dart';
import '../entities/group.dart';

class AddUsersUsecase {
  GroupsRepository groupsRepository;
  AddUsersUsecase({
    required this.groupsRepository,
  });
  Future<Either<NetworkExceptions, Group>> call(
      int groupId, List<int> usersIds) {
    return groupsRepository.addUsers(groupId, usersIds);
  }
}
