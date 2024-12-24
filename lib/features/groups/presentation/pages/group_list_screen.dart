import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_apps/core/theme/colors.dart';
import 'package:internet_apps/core/utils/app_string.dart';
import 'package:internet_apps/features/groups/presentation/Bloc/group_bloc.dart';
import 'package:internet_apps/features/groups/presentation/Bloc/group_event.dart';
import 'package:internet_apps/features/groups/presentation/Bloc/group_state.dart';
import 'package:internet_apps/features/groups/presentation/widgets/filter.dart';
import 'package:internet_apps/features/groups/presentation/widgets/group_builder.dart';
import 'package:internet_apps/features/groups/presentation/widgets/sort_icon.dart';
import '../../../../core/data/data_sources/local.dart';
import '../../../../core/helpers/dimensions_helper.dart';
import '../widgets/create_icon.dart';

class GroupListScreen extends StatelessWidget {
  const GroupListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding:  EdgeInsets.symmetric(
              horizontal: DimensionsHelper.widthPercentage(context, 3),
              vertical:  DimensionsHelper.heightPercentage(context, 3)
          ),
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
                  IconButton(
                    tooltip: 'invitation',
                    onPressed: () {
                      showDialog(
                          context: context,
                          builder: (context) {
                            return AlertDialog(
                                title: const Text("Invitations"),
                                content: Column(
                                  children: [
                                    Expanded(
                                      child: SizedBox(
                                        width: 300,
                                        height: 200,
                                        child: ListView.builder(
                                            itemCount: 2,
                                            shrinkWrap: true,
                                            itemBuilder: (context, index) {
                                              return ListTile(
                                                title: const Text("vmpv"),
                                                trailing: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.end,
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    IconButton(
                                                        onPressed: () {
                                                          GroupBloc.get(context).add(GetInvitationsEvent(userId: HiveService.userBox!.get('user')!.id ));
                                                        },
                                                        icon: const Icon(
                                                          Icons.check,
                                                          color: Colors.green,
                                                        )),
                                                    IconButton(
                                                        onPressed: () {},
                                                        icon: const Icon(
                                                          Icons.delete_outline,
                                                          color: ColorsManager
                                                              .red,
                                                        ))
                                                  ],
                                                ),
                                              );
                                            }),
                                      ),
                                    ),
                                  ],
                                ));
                          });
                    },
                    icon: const Icon(
                      Icons.group_outlined,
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
            return GroupBuilder(
              groups: state.groups,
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
    );
  }
}
