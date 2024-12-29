// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:internet_apps/core/theme/colors.dart';
import 'package:internet_apps/features/groups/domain/entities/group.dart';
import 'package:internet_apps/features/groups/presentation/pages/group_info_screen.dart';
import 'package:internet_apps/features/groups/presentation/widgets/group_name.dart';
import 'package:intl/intl.dart';
import '../../../../core/helpers/dimensions_helper.dart';
import '../../../../core/routing/web_router.dart';
import '../../../../core/utils/box_decoration_manager.dart';
import '../../../files/presentation/bloc/files_bloc/bloc.dart';
import '../../../files/presentation/bloc/files_bloc/bloc_event.dart';

class GroupItem extends StatelessWidget {
  const GroupItem({
    super.key,
    required this.group,
  });

  final Group group;

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return InkWell(
      onTap: () {
        FilesBloc.get(context).groupId = group.id;
        FilesBloc.get(context).add(GetGroupFilesEvent(group.id));
        GoRouter.of(context)
            .push("${WebRouter.kGroupListScreen}${WebRouter.kFilesListScreen}");
      },
      child: Container(
        width: DimensionsHelper.widthPercentage(context, 10),
        decoration: BoxDecorationManager.rounded20WithShadow(
            color:
                isDarkMode ? ColorsManager.primaryDark2 : ColorsManager.white,
            shadowColor:
                isDarkMode ? ColorsManager.black.withOpacity(.3) : null),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              // group.role == "Admin"
              //     ? Row(
              //         mainAxisAlignment: MainAxisAlignment.end,
              //         crossAxisAlignment: CrossAxisAlignment.start,
              //         children: [
              //           IconButton(
              //             onPressed: () {},
              //             icon: const Icon(Icons.more_vert_rounded),
              //           )
              //         ],
              //       )
              //     : const SizedBox(),
              Icon(
                Icons.group,
                size: 50,
                color: isDarkMode ? ColorsManager.white : ColorsManager.primary,
              ),
              const SizedBox(
                height: 10,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InkWell(
                      onTap: () {
                        // GoRouter.of(context).push(
                        //     "${WebRouter.kGroupListScreen}${WebRouter.kgroupInfo}");
                        showDialog(
                            context: context,
                            builder: (context) => Dialog(
                                  child: GroupInfoScreen(group: group),
                                ));
                      },
                      child: GroupName(
                        name: group.name,
                      )),
                  Text(
                    "${'created_at'.tr()} ${DateFormat('yyyy-MM-dd').format(DateTime.parse((group.created_at)))}",
                    style: const TextStyle(
                        color: ColorsManager.gray, fontSize: 14),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
