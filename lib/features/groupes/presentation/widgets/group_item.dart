import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:internet_apps/core/routing/web_router.dart';
import 'package:internet_apps/core/theme/colors.dart';
import 'package:internet_apps/features/groupes/presentation/screen/group_info_screen.dart';

class GroupItem extends StatefulWidget {
  const GroupItem({super.key});

  @override
  State<GroupItem> createState() => _GroupItemState();
}

class _GroupItemState extends State<GroupItem> {
  final GlobalKey key = GlobalKey();

  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      key: key,
      onLongPress: () async {
        final RenderBox overlay = Overlay.of(context).context.findRenderObject() as RenderBox;
        final RenderBox renderBox =key.currentContext!.findRenderObject() as RenderBox;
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
          ListTile(),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: InkWell(
              onTap: () {
                showDialog(context: context, builder: (context){
                  return Dialog(
                    child:GroupInfoScreen() ,
                  );
                });
                //GoRouter.of(context).push(WebRouter.groupInfo);
              },
              child: MouseRegion(
                onEnter: (_) {
                  setState(() {
                    isHovered = true;
                  });
                },
                onExit: (_) {
                  setState(() {
                    isHovered = false;
                  });
                },
                child: Text(
                  "group 1",
                  style: TextStyle(
                    decoration: isHovered
                        ? TextDecoration.underline
                        : TextDecoration.none,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
