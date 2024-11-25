// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:internet_apps/features/groups/domain/usecases/create_group_usecase.dart';
import 'package:internet_apps/features/groups/domain/usecases/get_all_groups_usecase.dart';
import 'package:internet_apps/features/groups/domain/usecases/get_members_usecase.dart';
import 'package:internet_apps/features/groups/presentation/Bloc/group_event.dart';
import 'package:internet_apps/features/groups/presentation/Bloc/group_state.dart';

import '../../../../core/domain/error_handler/network_exceptions.dart';

class GroupBloc extends Bloc<GroupEvent, GroupState> {
  GetAllGroupsUsecase allGroupsUsecase;
  CreateGroupUsecase createGroupUsecase;
  GetMembersUsecase membersUsecase;

  static GroupBloc get(context) => BlocProvider.of(context);

  GroupBloc({
    required this.allGroupsUsecase,
    required this.createGroupUsecase,
    required this.membersUsecase,
  }) : super(InitialState()) {
    on<GroupEvent>((event, emit) async {
      if (event is GetAllGroupsEvent) {
        emit(LoadingState());

        final result = await allGroupsUsecase(event.userId);
        result.fold((failure) {
          emit(ErrorState(message: NetworkExceptions.getErrorMessage(failure)));
        }, (groups) {
          emit(LoadedGroupState(groups: groups));
        });
      }

      if (event is GetMyGroupsEvent) {
        emit(LoadingState());
        // final result = await allGroupsUsecase(event.userId);
        // result.fold((failure) {
        //   emit(ErrorState(message: NetworkExceptions.getErrorMessage(failure)));
        // }, (result) {
        //   emit(LoadedGroupState(groups: result));
        // });
      }
      if (event is CreateGroupEvent) {
        emit(LoadingState());
        final result = await createGroupUsecase(event.name, event.description);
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
        final result = await membersUsecase(event.groupId);
        result.fold((failure) {
          emit(ErrorState(message: NetworkExceptions.getErrorMessage(failure)));
        }, (members) {
          emit(LoadedGroupMembersState(members:members ));
        });
      }
    });
  }
}
