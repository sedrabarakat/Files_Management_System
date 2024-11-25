// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dartz/dartz.dart';

import 'package:internet_apps/features/groups/domain/repositories/groups_repository.dart';

import '../../../../core/domain/error_handler/network_exceptions.dart';

class DeleteGroupUsecase {
  GroupsRepository groupsRepository;
  DeleteGroupUsecase({
    required this.groupsRepository,
  });
  Future<Either<NetworkExceptions, Unit>> call(int groupId) {
    return groupsRepository.deleteGroup(groupId);
  }
}
