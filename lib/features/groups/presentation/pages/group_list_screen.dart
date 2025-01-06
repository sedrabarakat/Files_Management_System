import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_apps/core/theme/colors.dart';
import 'package:internet_apps/core/utils/asset_manager.dart';
import 'package:internet_apps/features/groups/presentation/Bloc/group_bloc.dart';
import 'package:internet_apps/features/groups/presentation/Bloc/group_event.dart';
import 'package:internet_apps/features/groups/presentation/Bloc/group_state.dart';
import 'package:internet_apps/features/groups/presentation/widgets/custom_search_field.dart';
import 'package:internet_apps/features/groups/presentation/widgets/filter.dart';
import 'package:internet_apps/features/groups/presentation/widgets/group_builder.dart';
import 'package:internet_apps/features/groups/presentation/widgets/invitation_icon.dart';
import 'package:internet_apps/features/groups/presentation/widgets/sort_icon.dart';
import 'package:lottie/lottie.dart';
import '../../../../core/data/data_sources/local.dart';
import '../../../../core/helpers/dimensions_helper.dart';
import '../../domain/entities/group.dart';
import '../widgets/create_icon.dart';

// ignore: must_be_immutable
class GroupListScreen extends StatelessWidget {
  GroupListScreen({super.key});
  TextEditingController controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(
              horizontal: DimensionsHelper.widthPercentage(context, 3),
              vertical: DimensionsHelper.heightPercentage(context, 3)),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'group'.tr(),
                    style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: isDarkMode
                            ? ColorsManager.white
                            : ColorsManager.primary),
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
              Builder(builder: (context) {
                return Expanded(
                  child: CustomSearchField(
                      controller: controller,
                      hintText: 'search'.tr(),
                      onChanged: (_) {
                        if (controller.text.isNotEmpty) {
                          GroupBloc.get(context)
                              .add(SearchGroupsEvent(value: controller.text));
                        } else {
                          GroupBloc.get(context).add(GetAllGroupsEvent(
                              userId: HiveService.userBox!.get('user')!.id));
                        }
                      }),
                );
              }),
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
          // if (state is LoadingState) {
          //   return const Center(
          //     child: CircularProgressIndicator(),
          //   );
          // }

          if (state is LoadedGroupState) {
            return state.groups.isEmpty
                ? Center(
                    child: SizedBox(
                        width: 350,
                        height: 350,
                        child: Lottie.asset(AssetManager.emptyFolder)),
                  )
                : GroupBuilder(
                    groups: state.groups,
                  );
          }
          if (state is LoadedMyGroupState) {
            List<Group> myGroups = List.generate(
                state.groups.length,
                (index) => Group(
                    id: state.groups[index].id,
                    name: state.groups[index].name,
                    description: state.groups[index].description,
                    created_at: state.groups[index].created_at,
                    role: "Admin"));
            return myGroups.isEmpty
                ? Center(child: Lottie.asset(AssetManager.emptyFolder))
                : GroupBuilder(
                    groups: myGroups,
                  );
          }
          if (state is SearchGroupLoadedState) {
            List<Group> myGroups = List.generate(
                state.groups.length,
                (index) => Group(
                    id: state.groups[index].id,
                    name: state.groups[index].name,
                    description: state.groups[index].description,
                    created_at: state.groups[index].created_at,
                    role: "Admin"));
            return GroupBuilder(groups: myGroups);
          }
          if (state is LoadedAdminGroupState) {
            List<Group> groups = List.generate(
              state.groups.length,
              (index) => Group(
                  id: state.groups[index].id,
                  name: state.groups[index].name,
                  description: state.groups[index].description,
                  created_at: state.groups[index].created_at,
                  role: "Super Admin"),
            );
            return GroupBuilder(groups: groups);
          }
          if (state is ErrorState) {
            return Center(
              child: Text(state.message),
            );
          }
          return const Text('');
        })
      ],
    );
  }
}
