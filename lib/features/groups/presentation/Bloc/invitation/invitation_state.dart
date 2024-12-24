// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:internet_apps/features/auth/data/models/user_model.dart';

import '../../../data/models/invitation_model.dart';

class InvitationState {}

class InitialState extends InvitationState {}

class OfflineState extends InvitationState {}

class ErrorState extends InvitationState {
  final String message;
  ErrorState({
    required this.message,
  });
}

/////respond////
class SuccessRespondState extends InvitationState {}

class RespondLoadingState extends InvitationState {}

class RespondErrorState extends InvitationState {
  final String message;
  RespondErrorState({
    required this.message,
  });
}

////invitation/////

class LoadingInvitationState extends InvitationState {}

class LoadedInvitationsState extends InvitationState {
  final List<InvitationModel> invitations;

  LoadedInvitationsState({required this.invitations});
}

////invite//////
class InviteLoadingState extends InvitationState {}

class SuccessInvitaionState extends InvitationState {}

///////users//////////
class LoadedAllUsersState extends InvitationState {
  final List<UserModel> users;

  LoadedAllUsersState({required this.users});
}



class SearchUserLoadedState extends InvitationState {
  final List<UserModel> users;
  SearchUserLoadedState({
    required this.users,
  });
}

class SearchUserErrorState extends InvitationState {
  final String message;
  SearchUserErrorState({
    required this.message,
  });
}
