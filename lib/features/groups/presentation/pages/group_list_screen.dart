import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_apps/core/locator/locator.dart';
import 'package:internet_apps/core/theme/colors.dart';
import 'package:internet_apps/core/utils/app_string.dart';
import 'package:internet_apps/features/groups/domain/entities/group.dart';
import 'package:internet_apps/features/groups/presentation/Bloc/group_bloc.dart';
import 'package:internet_apps/features/groups/presentation/Bloc/group_event.dart';
import 'package:internet_apps/features/groups/presentation/Bloc/group_state.dart';
import 'package:internet_apps/features/groups/presentation/widgets/filter.dart';
import 'package:internet_apps/features/groups/presentation/widgets/group_builder.dart';
import 'package:internet_apps/features/groups/presentation/widgets/invitation_icon.dart';
import 'package:internet_apps/features/groups/presentation/widgets/sort_icon.dart';
import '../../../../core/data/data_sources/local.dart';
import '../widgets/create_icon.dart';

class GroupListScreen extends StatelessWidget {
  const GroupListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<GroupBloc>()
        ..add(GetAllGroupsEvent(userId: HiveService.userBox!.get('user')!.id)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(15.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      AppString.grouop,
                      style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: ColorsManager.primary),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    const Row(
                      children: [
                        SortIcon(),
                        SizedBox(
                          width: 20,
                        ),
                        Filter(),
                      ],
                    ),
                  ],
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    CreateIcon(),
                    const SizedBox(
                      width: 20,
                    ),
                    const InvitationIcon(),
                    const SizedBox(
                      width: 20,
                    ),
                  ],
                )
              ],
            ),
          ),
          BlocBuilder<GroupBloc, GroupState>(builder: (context, state) {
            if (state is LoadingState) {
              return const Center(
                child: CircularProgressIndicator(),
              );
            }
            if (state is LoadedGroupState) {
              return GroupBuilder(
                groups: state.groups,
              );
            }
            if (state is LoadedMyGroupState) {
              List<Group> myGroups = List.generate(state.groups.length, (index)=>Group(id: state.groups[index].id, name: state.groups[index].name, description: state.groups[index].description, created_at: state.groups[index].created_at, role: "Admin"));
              return GroupBuilder(
                groups:myGroups ,
              );
            }
            if (state is ErrorState) {
              return Center(
                child: Text(state.message),
              );
            }
            return const Text('somthig wrong');
          })
        ],
      ),
    );
  }
}
