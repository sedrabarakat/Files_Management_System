import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_apps/core/locator/locator.dart';
import 'package:internet_apps/core/theme/colors.dart';
import 'package:internet_apps/features/groups/domain/entities/group.dart';
import 'package:internet_apps/features/groups/presentation/Bloc/group_bloc.dart';
import 'package:internet_apps/features/groups/presentation/Bloc/group_event.dart';
import 'package:internet_apps/features/groups/presentation/Bloc/group_state.dart';
import 'package:internet_apps/features/groups/presentation/widgets/edit_group_name.dart';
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
                          ? IconButton(
                              onPressed: () {
                                editGroupName(context, group.id, group.name);
                              },
                              icon: const Icon(
                                Icons.edit,
                                color: ColorsManager.primary,
                              ))
                          : const SizedBox(),
                    ],
                  ),
                  group.role == "Admin"
                      ? IconButton(
                          tooltip: 'delete group',
                          onPressed: () {},
                          icon: const Icon(
                            Icons.delete_outline,
                            color: ColorsManager.red,
                          ))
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
              BlocBuilder<GroupBloc, GroupState>(builder: (context, state) {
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
                                      addMember(context);
                                    },
                                    icon: const Icon(Icons.person_add))
                                : const SizedBox(),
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
                                            const PopupMenuItem(
                                                child: Text('remove user'))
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
