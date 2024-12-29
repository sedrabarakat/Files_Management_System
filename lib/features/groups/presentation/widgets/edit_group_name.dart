import 'package:easy_localization/easy_localization.dart';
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
        title:  Text('edit_group_name'.tr(),style: TextStyle(fontSize: 16),),
        content: CustomTextFormField(
          controller: controller,
          hintText: 'group_name'.tr(),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(buildContext);
            },
            child:  Text('cancle'.tr()),
          ),
          ElevatedButton(
            onPressed: () {
              GroupBloc.get(context).add(EditGroupEvent(
                  groupId: index, name: controller.text, description: ''));
              Navigator.pop(buildContext);
              Navigator.pop(context);
            },
            child:  Text(
              'save'.tr(),
              style: TextStyle(color: ColorsManager.primary),
            ),
          ),
        ],
      );
    },
  );
  return newName;
}
