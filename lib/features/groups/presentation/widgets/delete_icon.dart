// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_apps/core/locator/locator.dart';
import '../../../../core/theme/colors.dart';
import '../Bloc/group_bloc.dart';
import '../Bloc/group_event.dart';

class DeleteIcon extends StatelessWidget {
  const DeleteIcon({
    super.key,
    required this.grouopId,
  });
  final int grouopId;

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;
    return BlocProvider(
      create: (context) => GroupBloc(groupsUseCases: getIt()),
      child: IconButton(
        tooltip: 'delete_group'.tr(),
        onPressed: () {
          showDialog(
              context: context,
              builder: (buildContext) {
                return AlertDialog(
                    backgroundColor: isDarkMode
                        ? ColorsManager.primaryDark2
                        : ColorsManager.white,
                    title: Text('delete_group'.tr()),
                    content: Text('delete_confirm'.tr()),
                    actions: [
                      TextButton(
                          child: Text("delete".tr()),
                          onPressed: () {
                            GroupBloc.get(context)
                                .add(DeleteGroupEvent(groupId: grouopId));

                            Navigator.pop(buildContext);
                          }),
                      TextButton(
                          child: Text("cancle".tr()),
                          onPressed: () {
                            Navigator.pop(buildContext);
                          })
                    ]);
              });
        },
        icon: const Icon(
          Icons.delete_outline,
          color: ColorsManager.red,
        ),
      ),
    );
  }
}
