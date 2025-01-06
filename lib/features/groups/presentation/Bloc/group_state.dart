// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:internet_apps/features/auth/data/models/user_model.dart';

import '../../domain/entities/group.dart';
import '../../domain/entities/group_respone.dart';

abstract class GroupState {}

class InitialState extends GroupState {}

class SuccessCreateState extends GroupState {}

class InitialCreateState extends GroupState {}

class LoadedGroupState extends GroupState {
  final List<Group> groups;

  LoadedGroupState({required this.groups});
}

class LoadedMyGroupState extends GroupState {
  final List<GroupRespone> groups;

  LoadedMyGroupState({required this.groups});
}

class LoadedAdminGroupState extends GroupState {
  final List<GroupRespone> groups;

  LoadedAdminGroupState({required this.groups});
}

class LoadedGroupMembersState extends GroupState {
  final List<UserModel> members;

  LoadedGroupMembersState({required this.members});
}

class LoadingState extends GroupState {}

class ErrorState extends GroupState {
  final String message;

  ErrorState({required this.message});
}

class OfflineState extends GroupState {}

////delete //////
class SuccessDeleteState extends GroupState {}

class DeleteLoadingState extends GroupState {}

//search///

class SearchGroupLoadingState extends GroupState {}

class SearchGroupLoadedState extends GroupState {
  final List<GroupRespone> groups;
  SearchGroupLoadedState({
    required this.groups,
  });
}

class SearchGroupErrorState extends GroupState {
  final String message;
  SearchGroupErrorState({
    required this.message,
  });
}

////remove user//
class SuccessRemoveUserState extends GroupState {}

class RemoveUserLoadingState extends GroupState {}

class RemoveUserErrorState extends GroupState {
  final String message;
  RemoveUserErrorState({
    required this.message,
  });
}

//edit name//

class SucessEditNameState extends GroupState{}


