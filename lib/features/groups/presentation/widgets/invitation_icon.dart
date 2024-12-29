import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_apps/core/locator/locator.dart';
import 'package:internet_apps/core/widgets/showsnackBar.dart';
import 'package:internet_apps/features/groups/presentation/Bloc/invitation/invitation_bloc.dart';
import 'package:internet_apps/features/groups/presentation/Bloc/invitation/invitation_state.dart';
import '../../../../core/data/data_sources/local.dart';
import '../../../../core/theme/colors.dart';
import '../Bloc/invitation/invitation_event.dart';

class InvitationIcon extends StatelessWidget {
  const InvitationIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<InvitationBloc>(
      create: (context) => InvitationBloc(groupsUseCases: getIt()),
      child: Builder(builder: (context) {
        return IconButton(
          tooltip: 'invitations'.tr(),
          onPressed: () {
            InvitationBloc.get(context).add(GetInvitationEvent(
                userId: HiveService.userBox!.get('user')!.id));
            showDialog(
                context: context,
                builder: (dialogContext) {
                  return BlocProvider.value(
                    value: BlocProvider.of<InvitationBloc>(context),
                    child: AlertDialog(
                      title: Text('invitations'.tr()),
                      content: BlocConsumer<InvitationBloc, InvitationState>(
                        listener: (context, state) {
                          if (state is SuccessRespondState) {
                            showSnackBar(context, "success_respond".tr(),
                                ColorsManager.green);
                          }
                        },
                        builder: (context, state) {
                          if (state is LoadingInvitationState) {
                            return const Center(
                                child: CircularProgressIndicator());
                          }
                          if (state is LoadedInvitationsState) {
                            int invitationId;
                            int count = state.invitations.length;
                            return count > 0
                                ? Column(
                                    children: [
                                      Expanded(
                                        child: SizedBox(
                                          width: 300,
                                          height: 200,
                                          child: ListView.builder(
                                              itemCount:
                                                  state.invitations.length,
                                              shrinkWrap: true,
                                              itemBuilder: (context, index) {
                                                invitationId =
                                                    state.invitations[index].id;
                                                print(state
                                                    .invitations[index].name);

                                                return Padding(
                                                  padding:
                                                      const EdgeInsets.all(8.0),
                                                  child: ListTile(
                                                    tileColor:
                                                        Colors.purple[100],
                                                    focusColor:
                                                        const Color.fromARGB(
                                                            255, 125, 100, 161),
                                                    shape:
                                                        RoundedRectangleBorder(
                                                            side:
                                                                BorderSide.none,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        20)),
                                                    title: Text(
                                                      state.invitations[index]
                                                          .name,
                                                      style: const TextStyle(
                                                          fontSize: 16),
                                                    ),
                                                    trailing: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment.end,
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      children: [
                                                        IconButton(
                                                          color: ColorsManager
                                                              .secondary,
                                                          onPressed: () {
                                                            print(invitationId);
                                                            InvitationBloc.get(
                                                                    context)
                                                                .add(
                                                              InvitationRespondEvent(
                                                                  invitationId:
                                                                      invitationId,
                                                                  isAccepted:
                                                                      1),
                                                            );
                                                          },
                                                          icon: const Icon(
                                                            Icons.check,
                                                          ),
                                                        ),
                                                        const SizedBox(
                                                          width: 8,
                                                        ),
                                                        IconButton(
                                                          color: ColorsManager
                                                              .secondary,
                                                          onPressed: () {
                                                            print(invitationId);
                                                            InvitationBloc.get(
                                                                    context)
                                                                .add(
                                                              InvitationRespondEvent(
                                                                  invitationId:
                                                                      invitationId,
                                                                  isAccepted:
                                                                      1),
                                                            );
                                                          },
                                                          icon: const Icon(
                                                            Icons.close,
                                                          ),
                                                        )
                                                      ],
                                                    ),
                                                  ),
                                                );
                                              }),
                                        ),
                                      ),
                                    ],
                                  )
                                : Center(
                                    child: Text("no_invitation_yet".tr()),
                                  );
                          }
                          return Text(state.toString());
                        },
                      ),
                    ),
                  );
                });
          },
          icon: const Icon(
            Icons.group_outlined,
          ),
        );
      }),
    );
  }
}
