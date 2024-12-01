// ignore_for_file: public_member_api_docs, sort_constructors_first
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
    return BlocProvider(
                create: (context)=> GroupBloc(groupsUseCases: getIt()),
      child: IconButton(
        tooltip: 'delete group',
        onPressed: () {
          showDialog(
              context: context,
              builder: (buildContext) {
                
                  return AlertDialog(
                      title: const Text('Delete Group'),
                      content:
                          const Text('Are you sure you want to delete this group'),
                      actions: [
                        TextButton(
                            child: const Text("delete"),
                            onPressed: () {
                              GroupBloc.get(context)
                                  .add(DeleteGroupEvent(groupId: grouopId));
                  
                              Navigator.pop(buildContext);
                            }),
                        TextButton(
                            child: const Text("cancle"),
                            onPressed: () {
                              Navigator.pop(buildContext);
                            })
                      ]
                      );
                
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
