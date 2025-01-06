// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:internet_apps/features/groups/domain/entities/group.dart';

abstract class GroupEvent {}

class CreateGroupEvent extends GroupEvent {
  final String name;
  final String description;

  CreateGroupEvent({required this.name, required this.description});
}


class DeleteGroupEvent extends GroupEvent {
  final int groupId;

  DeleteGroupEvent({required this.groupId});
}

class GetAllGroupsEvent extends GroupEvent {
  final int userId;

  GetAllGroupsEvent({required this.userId});
}

class GetMyGroupsEvent extends GroupEvent {
}

class AdminGetGroupsEvent extends GroupEvent {}


class GetAllGroupsMembersEvent extends GroupEvent {
  final int groupId;

  GetAllGroupsMembersEvent({required this.groupId});
}

class SortGroupsEvent extends GroupEvent {
  final bool sortByName;
  final List<Group> groups;

  SortGroupsEvent({
    required this.sortByName,
    required this.groups,
  });

}

class RemoveUserEvent extends GroupEvent {
  final int groupId;
  final int userId;
  RemoveUserEvent({
    required this.groupId,
    required this.userId,
  });
}

class SearchGroupsEvent extends GroupEvent {
String value;
  SearchGroupsEvent({
    required this.value,
  });

}


class EditGroupEvent extends GroupEvent {
  final int groupId;
  final String name;
  final String description;
  EditGroupEvent({
    required this.groupId,
    required this.name,
    required this.description,
  });
}
