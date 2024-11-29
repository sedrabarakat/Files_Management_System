import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_apps/core/data/data_sources/local.dart';
import 'package:internet_apps/core/helpers/dimensions_helper.dart';
import 'package:internet_apps/core/locator/locator.dart';
import 'package:internet_apps/core/theme/colors.dart';
import 'package:internet_apps/features/groups/presentation/Bloc/group_bloc.dart';
import 'package:internet_apps/features/groups/presentation/Bloc/group_event.dart';
import 'package:internet_apps/features/groups/presentation/Bloc/group_state.dart';
import 'package:internet_apps/features/groups/presentation/widgets/group_item.dart';
import '../widgets/create_icon.dart';

class GroupListScreen extends StatelessWidget {
  const GroupListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<GroupBloc>()..add(GetAllGroupsEvent(userId: HiveService.userBox!.get('user')!.id)),
      child: Container(
        margin: EdgeInsets.all(DimensionsHelper.widthPercentage(context, 2)),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: ColorsManager.gray.withOpacity(0.1)),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Groups",
                              style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: ColorsManager.primary),
                            ),
                            Row(
                              children: [
                                BlocBuilder<GroupBloc, GroupState>(
                                    builder: (context, state) {
                                  return PopupMenuButton<String>(
                                    itemBuilder: (context) {
                                      if (state is LoadedGroupState) {
                                        return [
                                          PopupMenuItem<String>(
                                            child: const Text('name'),
                                            onTap: () {
                                              BlocProvider.of<GroupBloc>(
                                                      context)
                                                  .add(SortGroupsEvent(
                                                      sortByName: true,
                                                      groups: state.groups));
                                            },
                                          ),
                                          PopupMenuItem<String>(
                                            child: const Text('lastes date'),
                                            onTap: () {
                                              BlocProvider.of<GroupBloc>(
                                                      context)
                                                  .add(SortGroupsEvent(
                                                      sortByName: false,
                                                      groups: state.groups));
                                            },
                                          )
                                        ];
                                      } else {
                                        return [];
                                      }
                                    },
                                    icon: const Icon(
                                      Icons.sort,
                                      color: ColorsManager.primary,
                                    ),
                                  );
                                }),
                                const SizedBox(
                                  width: 20,
                                ),
                                MaterialButton(
                                  onPressed: () {},
                                  textColor: ColorsManager.primary,
                                  color:
                                      const Color.fromARGB(255, 224, 194, 228),
                                  hoverColor:
                                      const Color.fromARGB(255, 175, 134, 180),
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(30)),
                                  child: const Text('My Groups'),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      // SizedBox(width: 200,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          BlocProvider(
                              create: (context) => getIt<GroupBloc>(),
                              child: CreateIcon()),
                          const SizedBox(
                            width: 20,
                          ),
                          IconButton(
                            tooltip: 'invite',
                            onPressed: () {},
                            icon: const Icon(
                              Icons.person_add_alt_1_outlined,
                              color: ColorsManager.primary,
                            ),
                          ),
                          const SizedBox(
                            width: 20,
                          ),
                        ],
                      )
                    ],
                  ),
                  BlocBuilder<GroupBloc, GroupState>(builder: (context, state) {
                    if (state is LoadingState) {
                      return const Center(
                        child: CircularProgressIndicator(),
                      );
                    }
                    if (state is LoadedGroupState) {
                      return Expanded(
                        child: ListView.separated(
                          separatorBuilder: (context, index) {
                            return const Divider();
                          },
                          itemCount: state.groups.length,
                          itemBuilder: (context, index) {
                            return Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 10),
                                child: GroupItem(group: state.groups[index]));
                          },
                        ),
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
            ),
          ],
        ),
      ),
    );
  }
}
