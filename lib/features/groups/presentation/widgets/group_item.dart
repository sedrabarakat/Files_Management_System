// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:internet_apps/core/routing/web_router.dart';

import 'package:internet_apps/core/theme/colors.dart';
import 'package:internet_apps/features/files/presentation/bloc/files_bloc/bloc.dart';
import 'package:internet_apps/features/files/presentation/bloc/files_bloc/bloc_event.dart';
import 'package:internet_apps/features/groups/domain/entities/group.dart';
import 'package:internet_apps/features/groups/presentation/pages/group_info_screen.dart';

import 'group_name.dart';

class GroupItem extends StatelessWidget {
  GroupItem({super.key, 
    required this.group,
  });

  final Group group;
  final GlobalKey keyy = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return InkWell(
      key: keyy,
      onLongPress: () async {
        final RenderBox overlay =
            Overlay.of(context).context.findRenderObject() as RenderBox;
        final RenderBox renderBox =
            keyy.currentContext!.findRenderObject() as RenderBox;
        final Offset offset = renderBox.localToGlobal(Offset.zero);
        final selectedOption = await showMenu(
          color: ColorsManager.secondary,
          context: context,
          position: RelativeRect.fromLTRB(
            offset.dx,
            offset.dy,
            overlay.size.width - offset.dx - renderBox.size.width,
            overlay.size.height - offset.dy - renderBox.size.height,
          ),
          items: [
            const PopupMenuItem(
              child: Text('edit'),
            ),
            const PopupMenuItem(
              child: Text('delete'),
            ),
            const PopupMenuItem(
              child: Text('add member'),
            ),
          ],
        );

        if (selectedOption == 'edit') {
        } else if (selectedOption == 'delete') {
        } else if (selectedOption == 'add member') {}
      },
      child: Stack(
        children: [
           ListTile(
             selectedColor: ColorsManager.basicBackground,
            onTap: (){
              FilesBloc.get(context).add(GetGroupFilesEvent(group.id));
              GoRouter.of(context).push("${WebRouter.kGroupListScreen}${WebRouter.kFilesListScreen}");
            },
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: InkWell(
              onTap: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return  Dialog(
                      child: GroupInfoScreen(group: group,),
                    );
                  },
                );
              },
              child: GroupName(
                name: group.name,
                date: group.created_at,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
