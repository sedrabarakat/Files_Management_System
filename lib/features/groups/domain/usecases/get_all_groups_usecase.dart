// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dartz/dartz.dart';
import 'package:internet_apps/features/groups/domain/repositories/groups_repository.dart';

import '../../../../core/domain/error_handler/network_exceptions.dart';
import '../entities/group.dart';

class GetAllGroupsUsecase {
  GroupsRepository groupsRepository;
  GetAllGroupsUsecase({
    required this.groupsRepository,
  });
  Future<Either<NetworkExceptions, List<Group>>> call(int userId) {
    return groupsRepository.getAllGroups(userId);
  }
}
