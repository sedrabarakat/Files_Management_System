
import 'package:flutter/material.dart';

import '../../../../core/theme/colors.dart';
import '../../../../core/widgets/custom_text_form_field.dart';

void editGroupName(BuildContext context, int index, String groupName) {
  final TextEditingController controller =
      TextEditingController(text: groupName);

  showDialog(
    context: context,
    builder: (context) {
      return AlertDialog(
        title: const Text(' Edit Group Name'),
        content: CustomTextFormField(
          controller: controller,
          hintText: 'group name',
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
              style: TextStyle(color: ColorsManager.primary),
            ),
          ),
        ],
      );
    },
  );
}
