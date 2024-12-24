import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_apps/features/groups/presentation/Bloc/invitation/invitation_event.dart';
import 'package:internet_apps/features/groups/presentation/Bloc/invitation/invitation_state.dart';
import '../../../../../core/domain/error_handler/network_exceptions.dart';
import '../../../domain/usecases/groups_usecases.dart';

class InvitationBloc extends Bloc<InvitationEvent, InvitationState> {
  GetGroupsUseCases groupsUseCases;

  static InvitationBloc get(context) => BlocProvider.of(context);

  InvitationBloc({
    required this.groupsUseCases,
  }) : super(InitialState()) {
    on<InvitationEvent>((event, emit) async {
      if (event is GetInvitationEvent) {
        emit(LoadingInvitationState());
        final result = await groupsUseCases.getInvitations(event.userId);
        result.fold((failure) {
          emit(ErrorState(message: NetworkExceptions.getErrorMessage(failure)));
        }, (invitations) {
          emit(LoadedInvitationsState(invitations: invitations));
        });
      }

      if (event is GetAllUsersEvent) {
        emit(LoadingInvitationState());
        final result = await groupsUseCases.getAllUsers();
        result.fold((failure) {
          emit(ErrorState(message: NetworkExceptions.getErrorMessage(failure)));
        }, (users) {
          emit(LoadedAllUsersState(users: users));
        });
      }
      if (event is InviteUsersEvent) {
        emit(InviteLoadingState());
        final result =
            await groupsUseCases.inviteUsers(event.ids, event.grouopId);
        result.fold((failure) {
          emit(ErrorState(message: NetworkExceptions.getErrorMessage(failure)));
        }, (users) {
          emit(SuccessInvitaionState());
        });
      }

      if (event is InvitationRespondEvent) {
        emit(RespondLoadingState());
        final response = await groupsUseCases.inviteRespond(
            event.isAccepted, event.invitationId);
        response.fold((failure) {
          emit(RespondErrorState(
              message: NetworkExceptions.getErrorMessage(failure)));
        }, (users) {
          emit(SuccessRespondState());
        });
      }

      if (event is SearchUsersEvent) {
        emit(LoadingInvitationState());
        final result = await groupsUseCases.searchUsers(event.value);
        result.fold((failure) {
          emit(SearchUserErrorState(
              message: NetworkExceptions.getErrorMessage(failure)));
        }, (users) {
          emit(SearchUserLoadedState(users: users));
        });
      }
    });
  }
}
