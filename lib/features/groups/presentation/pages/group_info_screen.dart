import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_apps/core/locator/locator.dart';
import 'package:internet_apps/core/theme/colors.dart';
import 'package:internet_apps/core/widgets/custom_button.dart';
import 'package:internet_apps/features/groups/domain/entities/group.dart';
import 'package:internet_apps/features/groups/presentation/Bloc/group_bloc.dart';
import 'package:internet_apps/features/groups/presentation/Bloc/group_event.dart';
import 'package:internet_apps/features/groups/presentation/Bloc/group_state.dart';

class GroupInfoScreen extends StatelessWidget {
  const GroupInfoScreen({super.key, required this.group});
  final Group group;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          getIt<GroupBloc>()..add(GetAllGroupsMembersEvent(groupId: group.id)),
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
                  IconButton(
                      onPressed: () {
                        _editItem(context, group.id, group.name);
                      },
                      icon: const Icon(Icons.edit)),
                ],
              ),
              PopupMenuButton(itemBuilder: (context) {
                return [
                  PopupMenuItem(
                      child: const Text('Delete Group'), onTap: () {}),
                ];
              })
            ],
          ),
          const Divider(),
          BlocBuilder<GroupBloc, GroupState>(builder: (context, state) {
            if (state is LoadedGroupMembersState) {
              return Expanded(
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Text(
                            '${state.members.length} Members',
                            style: const TextStyle(fontSize: 18),
                          ),
                        ),
                        IconButton(
                            tooltip: 'add member',
                            onPressed: () {
                              addMember(context);
                            },
                            icon: const Icon(Icons.person_add)),
                      ],
                    ),
                    Expanded(
                      child: ListView.builder(
                          itemCount: state.members.length,
                          itemBuilder: (context, index) {
                            final GlobalKey key = GlobalKey();
                            return Padding(
                              padding: const EdgeInsets.all(8.0),
                              child: GestureDetector(
                                key: key,
                                // onTap: () async {
                                //   final RenderBox overlay = Overlay.of(context)
                                //       .context
                                //       .findRenderObject() as RenderBox;
                                //   final RenderBox renderBox = key.currentContext!
                                //       .findRenderObject() as RenderBox;
                                //   final Offset offset =
                                //       renderBox.localToGlobal(Offset.zero);
                                //   await showMenu(
                                //       color: ColorsManager.secondary,
                                //       context: context,
                                //       position: RelativeRect.fromLTRB(
                                //         offset.dx,
                                //         offset.dy,
                                //         overlay.size.width - offset.dx,
                                //         overlay.size.height -
                                //             offset.dy -
                                //             renderBox.size.height,
                                //       ),
                                //       items: [
                                //         const PopupMenuItem(
                                //           height: 30,
                                //           child: Text('remove user'),
                                //         )
                                //       ]);
                                // },
                                child: ListTile(
                                  leading: const CircleAvatar(
                                    backgroundColor: ColorsManager.gray,
                                  ),
                                  title: Text('${state.members[index].firstName} ${state.members[index].lastName} '),
                                ),
                              ),
                            );
                          }),
                    ),
                  ],
                ),
              );
            } 
            else{
              return const Center(child: CircularProgressIndicator());
            }
            
          }),
        ],
      ),
    );
  }

  void addMember(BuildContext context) {
    showDialog(
        context: context,
        builder: (context) {
          List<bool> selectedItems = List.generate(10, (index) => false);
          return AlertDialog(
            title: const Text('Add Member'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Members'),
                const TextField(
                  decoration: InputDecoration(),
                ),
                Expanded(
                  child: SizedBox(
                    width: 300,
                    height: 100,
                    child: ListView.builder(
                        itemCount: 10,
                        itemBuilder: (context, index) {
                          return StatefulBuilder(builder: (context, setState) {
                            return ListTile(
                              title: Text('member $index'),
                              trailing: selectedItems[index]
                                  ? const Icon(Icons.check_box_outlined)
                                  : const Icon(Icons.crop_square_rounded),
                              onTap: () {
                                setState(() {
                                  selectedItems[index] = !selectedItems[index];
                                });
                              },
                            );
                          });
                        }),
                  ),
                ),
              ],
            ),
            actions: [
              SizedBox(
                width: 300,
                child: CustomButton(
                  onPress: () {},
                  title: 'add members',
                ),
              )
            ],
          );
        });
  }
}

void _editItem(BuildContext context, int index, String groupName) {
  final TextEditingController controller =
      TextEditingController(text: groupName);

  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Text(' Edit Group Name'),
        content: TextFormField(
          controller: controller,
          decoration: const InputDecoration(
            labelText: 'Group Name',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text('cancle'),
          ),
          ElevatedButton(
            onPressed: () {},
            child: const Text(
              'Save',
              style: TextStyle(color: ColorsManager.white),
            ),
          ),
        ],
      );
    },
  );
}
