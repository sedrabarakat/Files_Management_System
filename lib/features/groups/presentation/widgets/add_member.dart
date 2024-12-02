import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_apps/core/locator/locator.dart';
import 'package:internet_apps/features/groups/presentation/Bloc/invitation/invitation_bloc.dart';
import 'package:internet_apps/features/groups/presentation/Bloc/invitation/invitation_event.dart';
import 'package:internet_apps/features/groups/presentation/Bloc/invitation/invitation_state.dart';
import 'package:internet_apps/features/groups/presentation/widgets/custom_search_field.dart';
import 'package:internet_apps/features/groups/presentation/widgets/user_list_builder.dart';
import '../../../../core/widgets/custom_button.dart';
import '../../../../core/widgets/showsnackBar.dart';

List<int> usersIds = [];

void addMember(BuildContext context, int grouopId) {
  TextEditingController controller = TextEditingController();

  showDialog(
      context: context,
      builder: (context) {
        return BlocProvider<InvitationBloc>(
          create: (context) =>
              InvitationBloc(groupsUseCases: getIt())..add(GetAllUsersEvent()),
          child: AlertDialog(
            title: const Text('Add Members'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text('Users'),
                    ],
                  ),
                ),
                Builder(builder: (context) {
                  return CustomSearchField(
                    onChanged: (_) {
                      if (controller.text.isNotEmpty) {
                        InvitationBloc.get(context)
                            .add(SearchUsersEvent(value: controller.text));
                      } else {
                        InvitationBloc.get(context).add(GetAllUsersEvent());
                      }
                    },
                    controller: controller,
                    hintText: 'search user',
                  );
                }),
                BlocBuilder<InvitationBloc, InvitationState>(
                    builder: (context, state) {
                  if (state is LoadingInvitationState) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }
                  if (state is LoadedAllUsersState) {
                    return UserListBuilder(users: state.users);
                  }
                  if (state is SearchUserLoadedState) {
                    return UserListBuilder(users: state.users);
                  }
                  return const SizedBox();
                }),
              ],
            ),
            actions: [
              BlocConsumer<InvitationBloc, InvitationState>(
                listener: (context, state) {
                  if (state is SuccessInvitaionState) {
                    Navigator.pop(context);
                    showSnackBar(
                      context,
                      'invitation sended successfully',
                      Colors.green,
                    );
                  } else if (state is ErrorState) {
                    Navigator.pop(context);
                    showSnackBar(context, state.message, Colors.red);
                  }
                },
                builder: (context, state) {
                  if (state is InviteLoadingState) {
                    return const Center(
                      child: CircularProgressIndicator(),
                    );
                  }

                  return CustomButton(
                    width: 300,
                    height: 50,
                    onPress: () {
                      InvitationBloc.get(context).add(
                          InviteUsersEvent(ids: usersIds, grouopId: grouopId));
                    },
                    title: 'add members',
                  );
                },
              )
            ],
          ),
        );
      });
}
