import 'package:flutter/material.dart';
import 'package:internet_apps/features/groups/domain/entities/group.dart';

import '../../../../core/helpers/dimensions_helper.dart';
import '../../../../core/helpers/responsive_helper.dart';
import 'group_item.dart';

class GroupBuilder extends StatelessWidget {
  const GroupBuilder({super.key, required this.groups});

  final List<Group> groups;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GridView.builder(
        padding: EdgeInsets.symmetric(
            horizontal: DimensionsHelper.widthPercentage(context, 5),
            vertical: DimensionsHelper.heightPercentage(context, 5)),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: ResponsiveHelper.isDesktop(context)
              ? 4
              : ResponsiveHelper.isTablet(context)
                  ? 3
                  : ResponsiveHelper.isMobile(context)
                      ? 1
                      : 0,
          mainAxisExtent: DimensionsHelper.heightPercentage(context, 23),
          mainAxisSpacing: DimensionsHelper.heightPercentage(context, 5),
          crossAxisSpacing: DimensionsHelper.widthPercentage(context, 2),
        ),
        itemCount: groups.length,
        itemBuilder: (context, index) {
          return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: GroupItem(group: groups[index]));
        },
      ),
    );
  }
}
