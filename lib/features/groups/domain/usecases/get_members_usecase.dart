// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:dartz/dartz.dart';

import 'package:internet_apps/features/groups/domain/repositories/groups_repository.dart';

import '../../../../core/domain/error_handler/network_exceptions.dart';
import '../../../auth/data/models/user_model.dart';

class GetMembersUsecase {
  GroupsRepository groupsRepository;
  GetMembersUsecase( {
    required this.groupsRepository,
  });
  Future<Either<NetworkExceptions, List<UserModel>>> call(int groupId) {
    return groupsRepository.getMembers(groupId);
  }
}
