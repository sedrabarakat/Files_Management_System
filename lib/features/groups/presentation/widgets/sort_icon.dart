import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../Bloc/group_bloc.dart';
import '../Bloc/group_event.dart';
import '../Bloc/group_state.dart';

class SortIcon extends StatelessWidget {
  const SortIcon({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<GroupBloc, GroupState>(builder: (context, state) {
      return PopupMenuButton<String>(
        itemBuilder: (context) {
          if (state is LoadedGroupState) {
            return [
              PopupMenuItem<String>(
                child: Text('name'.tr()),
                onTap: () {
                  BlocProvider.of<GroupBloc>(context).add(
                      SortGroupsEvent(sortByName: true, groups: state.groups));
                },
              ),
              PopupMenuItem<String>(
                child: Text('last_date'.tr()),
                onTap: () {
                  BlocProvider.of<GroupBloc>(context).add(
                      SortGroupsEvent(sortByName: false, groups: state.groups));
                },
              )
            ];
          } else {
            return [];
          }
        },
        icon: const Icon(
          Icons.sort,
        ),
      );
    });
  }
}
