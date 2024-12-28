import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_apps/core/locator/locator.dart';
import 'package:internet_apps/core/theme/colors.dart';
import 'package:internet_apps/core/widgets/showsnackBar.dart';
import 'package:internet_apps/features/groups/domain/entities/group.dart';
import 'package:internet_apps/features/groups/presentation/Bloc/group_bloc.dart';
import 'package:internet_apps/features/groups/presentation/Bloc/group_event.dart';
import 'package:internet_apps/features/groups/presentation/Bloc/group_state.dart';
import 'package:internet_apps/features/groups/presentation/widgets/delete_icon.dart';
import 'package:internet_apps/features/groups/presentation/widgets/edit_group_name.dart';
import '../../../../core/data/data_sources/local.dart';
import '../widgets/add_member.dart';

class GroupInfoScreen extends StatelessWidget {
  const GroupInfoScreen({super.key, required this.group});
  final Group group;
  
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          getIt<GroupBloc>()..add(GetAllGroupsMembersEvent(groupId: group.id)),
      child: SizedBox(
        width: 500,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Text(
                          group.name,
                          style: const TextStyle(fontSize: 30),
                        ),
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      group.role == "Admin"
                          ? Builder(
                            builder: (context) {
                              return IconButton(
                                  onPressed: () {
                                    editGroupName(context, group.id, group.name);
                                  GroupBloc.get(context).add(GetAllGroupsEvent(
                                      userId: HiveService.userBox!
                                          .get('user')!
                                          .id));
                                  },
                                  icon: const Icon(
                                    Icons.edit,
                                    color: ColorsManager.primary,
                                  ),);
                            }
                          )
                          : const SizedBox(),
                    ],
                  ),
                  group.role == "Admin"
                      ? DeleteIcon(grouopId: group.id)
                      : IconButton(
                          tooltip: "leave group",
                          onPressed: () {},
                          icon: const Icon(
                            Icons.logout_rounded,
                            color: ColorsManager.red,
                          ))
                ],
              ),
              const SizedBox(
                height: 10,
              ),
              BlocConsumer<GroupBloc, GroupState>(listener: (context, state) {
                if (state is SuccessDeleteState) {
                  Navigator.pop(context);
                  showSnackBar(
                      context,
                      "group ${group.name} deleted successfully",
                      ColorsManager.green);
                }
              }, builder: (context, state) {
                if (state is LoadedGroupMembersState) {
                  return Expanded(
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8),
                              child: Text(
                                '${state.members.length} members'.tr(),
                                style: const TextStyle(fontSize: 18),
                              ),
                            ),
                            group.role == "Admin"
                                ? IconButton(
                                    tooltip: 'add_member'.tr(),
                                    onPressed: () {
                                      addMember(context, group.id);
                                    },
                                    icon: const Icon(Icons.person_add))
                                :  const SizedBox(),
                          ],
                        ),
                        Expanded(
                          child: ListView.builder(
                              itemCount: state.members.length,
                              itemBuilder: (context, index) {
                                return Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: ListTile(
                                    leading: const CircleAvatar(
                                      backgroundColor: ColorsManager.gray,
                                    ),
                                    title: Text(
                                        '${state.members[index].firstName} ${state.members[index].lastName} '),
                                    trailing: PopupMenuButton(
                                        child: const Icon(Icons.more_vert),
                                        itemBuilder: (context) {
                                          return [
                                            PopupMenuItem(
                                              onTap: () {
                                                showDialog(
                                                    context: context,
                                                    builder: (buildContext) {
                                                      return AlertDialog(
                                                          title: const Text(
                                                              'Remove User'),
                                                          content: Text(
                                                              'Are you sure you want to remove this ${state.members[index].firstName}'),
                                                          actions: [
                                                            TextButton(
                                                                child: const Text(
                                                                    "remove"),
                                                                onPressed: () {
                                                                  GroupBloc.get(context).add(RemoveUserEvent(
                                                                      groupId:
                                                                          group
                                                                              .id,
                                                                      userId: state
                                                                          .members[
                                                                              index]
                                                                          .id));

                                                                  Navigator.pop(
                                                                      buildContext);
                                                                                            GroupBloc.get(
                                                                          context)
                                                                      .add(GetAllGroupsMembersEvent(
                                                                          groupId:
                                                                              group.id));

                                                                }),
                                                            TextButton(
                                                                child: const Text(
                                                                    "cancle"),
                                                                onPressed: () {
                                                                  Navigator.pop(
                                                                      buildContext);
                                                                })
                                                          ]);
                                                    });
                                              },
                                              child: const Text('remove user'),
                                            )
                                          ];
                                        }),
                                  ),
                                );
                              }),
                        ),
                      ],
                    ),
                  );
                } else {
                  return const Center(child: CircularProgressIndicator());
                }
              }),
            ],
          ),
        ),
      ),
    );
  }
}
