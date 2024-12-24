// ignore_for_file: public_member_api_docs, sort_constructors_first
class InvitationEvent {}

class GetInvitationEvent extends InvitationEvent {
  final int userId;
  GetInvitationEvent({
    required this.userId,
  });
}

class GetAllUsersEvent extends InvitationEvent {}

class InviteUsersEvent extends InvitationEvent {
  final List<int> ids;
  final int grouopId;
  InviteUsersEvent({
    required this.ids,
    required this.grouopId,
  });
}

class InvitationRespondEvent extends InvitationEvent {
  final int invitationId;
  final int isAccepted;
  InvitationRespondEvent({
    required this.invitationId,
    required this.isAccepted,
  });

}
class SearchUsersEvent extends InvitationEvent {
  final String value;
  SearchUsersEvent({
    required this.value,
  });
}

