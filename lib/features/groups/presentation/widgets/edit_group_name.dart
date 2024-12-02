import 'package:flutter/material.dart';
import 'package:internet_apps/features/groups/presentation/Bloc/group_bloc.dart';
import 'package:internet_apps/features/groups/presentation/Bloc/group_event.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/widgets/custom_text_form_field.dart';

String editGroupName(BuildContext context, int index, String groupName) {
  final TextEditingController controller =
      TextEditingController(text: groupName);
  String newName = groupName;

  showDialog(
    context: context,
    builder: (buildContext) {
      return AlertDialog(
        title: const Text(' Edit Group Name'),
        content: CustomTextFormField(
          controller: controller,
          hintText: 'group name',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(buildContext);
            },
            child: const Text('cancle'),
          ),
          ElevatedButton(
            onPressed: () {
              GroupBloc.get(context).add(EditGroupEvent(
                  groupId: index, name: controller.text, description: ''));
              Navigator.pop(buildContext);
              Navigator.pop(context);
            },
            child: const Text(
              'Save',
              style: TextStyle(color: ColorsManager.primary),
            ),
          ),
        ],
      );
    },
  );
  return newName;
}
