// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dartz/dartz.dart';
import 'package:internet_apps/features/groups/domain/entities/group_respone.dart';
import 'package:internet_apps/features/groups/domain/repositories/groups_repository.dart';

import '../../../../core/domain/error_handler/network_exceptions.dart';

class CreateGroupUsecase {
  GroupsRepository groupsRepository;
  CreateGroupUsecase({
    required this.groupsRepository,
  });

  Future<Either<NetworkExceptions, GroupRespone>> call(
      String name, String description) {
    return groupsRepository.createGroup(name, description);
  }
}
