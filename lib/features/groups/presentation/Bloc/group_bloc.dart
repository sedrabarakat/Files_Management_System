// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_apps/features/auth/data/models/user_model.dart';
import 'package:internet_apps/features/groups/domain/usecases/groups_usecases.dart';
import 'package:internet_apps/features/groups/presentation/Bloc/group_event.dart';
import 'package:internet_apps/features/groups/presentation/Bloc/group_state.dart';
import '../../../../core/domain/error_handler/network_exceptions.dart';
import '../../domain/entities/group.dart';

class GroupBloc extends Bloc<GroupEvent, GroupState> {
  GetGroupsUseCases groupsUseCases;

  static GroupBloc get(context) => BlocProvider.of(context);

  Map<int, String> groupsNames = {};
    Map<int, String> usersNames = {};

  GroupBloc({
    required this.groupsUseCases,
  }) : super(InitialState()) {
    on<GroupEvent>((event, emit) async {
      if (event is GetAllGroupsEvent) {
        emit(LoadingState());
        final result = await groupsUseCases.getAllGroupsUseCase(event.userId);
        result.fold((failure) {
          emit(ErrorState(message: NetworkExceptions.getErrorMessage(failure)));
        }, (groups) {
          groupsNames = Group.getGroupsNames(groups: groups);
          emit(LoadedGroupState(groups: groups));
        });
      }

      if (event is GetMyGroupsEvent) {
        emit(LoadingState());
        final result = await groupsUseCases.getMyGroup();
        result.fold((failure) {
          emit(ErrorState(message: NetworkExceptions.getErrorMessage(failure)));
        }, (result) {
          emit(LoadedMyGroupState(groups: result));
        });
      }

      if (event is CreateGroupEvent) {
        emit(LoadingState());
        final result = await groupsUseCases.createGroupUseCase(
            event.name, event.description);
        result.fold((failure) {
          emit(ErrorState(message: NetworkExceptions.getErrorMessage(failure)));
        }, (_) {
          emit(SuccessCreateState());
        });
      }

      if (event is SortGroupsEvent) {
        if (event.groups.isEmpty) return;
        if (event.sortByName) {
          event.groups.sort((a, b) => a.name.compareTo(b.name));
        } else {
          event.groups.sort((a, b) => b.created_at.compareTo(a.created_at));
        }
        emit(LoadedGroupState(groups: event.groups));
      }

      if (event is GetAllGroupsMembersEvent) {
        emit(LoadingState());
        final result = await groupsUseCases.getMembersUseCase(event.groupId);
        result.fold((failure) {
          emit(ErrorState(message: NetworkExceptions.getErrorMessage(failure)));
        }, (members) {
          
          usersNames= getMembersNames(members: members);
          print(usersNames);
          emit(LoadedGroupMembersState(members: members));
        });
      }

      if (event is DeleteGroupEvent) {
        emit(DeleteLoadingState());
        final result = await groupsUseCases.deleteGroupUseCase(event.groupId);
        result.fold((failure) {
          emit(ErrorState(message: NetworkExceptions.getErrorMessage(failure)));
        }, (members) {
          emit(SuccessDeleteState());
        });
      }

      if (event is SearchGroupsEvent) {
        emit(LoadingState());
        final result = await groupsUseCases.searchGroups(event.value);
        result.fold((failure) {
          emit(SearchGroupErrorState(
              message: NetworkExceptions.getErrorMessage(failure)));
        }, (groups) {
          emit(SearchGroupLoadedState(groups: groups));
        });
      }

      if (event is RemoveUserEvent) {
        emit(RemoveUserLoadingState());
        final result =
            await groupsUseCases.removeUser(event.groupId, event.userId);
        result.fold((failure) {
          emit(RemoveUserErrorState(
              message: NetworkExceptions.getErrorMessage(failure)));
        }, (users) {
          emit(SuccessRemoveUserState());
        });
      }

      if (event is EditGroupEvent) {
        emit(LoadingState());
        final result = await groupsUseCases.editGroup(
            event.groupId, event.name, event.description);
        result.fold((failure) {
          emit(ErrorState(message: NetworkExceptions.getErrorMessage(failure)));
        }, (_) {
          emit(SucessEditNameState());
        });
      }

      if (event is AdminGetGroupsEvent) {
        emit(LoadingState());
        final result = await groupsUseCases.adminGroups();
        result.fold((failure) {
          emit(ErrorState(message: NetworkExceptions.getErrorMessage(failure)));
        }, (groups) {
          emit(LoadedAdminGroupState(groups: groups));
        });
      }
    });
  }
}

 Map<int,String> getMembersNames({
    required List<UserModel>members
}){
    Map<int,String> membersName={};
    for(int i=0;i<members.length;i++){
      membersName[members[i].id]=members[i].firstName;
    }
    return membersName;
  }
