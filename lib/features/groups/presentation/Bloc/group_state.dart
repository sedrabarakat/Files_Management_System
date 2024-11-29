import 'package:internet_apps/features/auth/data/models/user_model.dart';

import '../../domain/entities/group.dart';

abstract class GroupState {}
class InitialState extends GroupState {}


class SuccessCreateState extends GroupState {}
class SuccessDeleteState extends GroupState {}

class InitialCreateState extends GroupState{}

class LoadedGroupState extends GroupState {
  final List<Group> groups;

  LoadedGroupState({required this.groups});
}
class LoadedInvitationsGroupState extends GroupState {
  final List<Group> groups;

  LoadedInvitationsGroupState({required this.groups});
}
class LoadedMyGroupState extends GroupState {
  final List<Group> groups;

  LoadedMyGroupState({required this.groups});
}

class LoadedGroupMembersState extends GroupState {
  final List<UserModel> members;

  LoadedGroupMembersState({required this.members});
}



class LoadingState extends GroupState {}

class ErrorState extends GroupState {
  final String message;

  ErrorState( {required this.message});
}

class OfflineState extends GroupState {}
