import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/material.dart';
import 'package:internet_apps/core/helpers/dimensions_helper.dart';
import 'package:internet_apps/core/theme/colors.dart';
import 'package:internet_apps/core/utils/box_decoration_manager.dart';
import 'package:internet_apps/core/utils/style_manager.dart';
import 'package:internet_apps/features/files/presentation/bloc/files_bloc/bloc.dart';
import 'package:internet_apps/features/files/presentation/bloc/files_bloc/bloc_event.dart';
import '../../../../core/widgets/file_asset.dart';
import '../../data/model/file_model.dart';

Widget fileCell(
    {required BuildContext context,
    required int index,
    required FileModel file}) {
  final isDarkMode = Theme.of(context).brightness == Brightness.dark;
  FilesBloc bloc = FilesBloc.get(context);
  return GestureDetector(
    onTap: () {
      bloc.add(GetFileEvent(file.id!));
      bloc.openFile();
    },
    child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: DimensionsHelper.widthPercentage(context, 2),
          //vertical  : DimensionsHelper.heightPercentage(context, 4),
        ),
        //height: DimensionsHelper.heightPercentage(context, 20),
        width: (!bloc.isOpened)
            ? DimensionsHelper.widthPercentage(context, 10)
            : DimensionsHelper.widthPercentage(context, 20),
        decoration: BoxDecorationManager.rounded20WithShadow(
            color:
                isDarkMode ? ColorsManager.primaryDark2 : ColorsManager.white,
            shadowColor:
                isDarkMode ? ColorsManager.black.withOpacity(.3) : null),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            fileAsset(context: context),
            SizedBox(
              height: DimensionsHelper.heightPercentage(context, 3),
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "${file.name}",
                        style: StyleManager.boldPoppinsStyle(
                          context: context,
                          color: isDarkMode
                              ? ColorsManager.white
                              : ColorsManager.black,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                      Text(
                        "${file.status}",
                        style: StyleManager.mediumPoppinsStyle(
                          context: context,
                          color: isDarkMode
                              ? ColorsManager.white
                              : ColorsManager.black,
                        ),
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                    ],
                  ),
                ),
                const Expanded(child: SizedBox()),
                if (bloc.isBookFile)
                  ConditionalBuilder(
                    condition: bloc.containsCheckInList(
                            version: file.version!, id: file.id!) ==
                        false,
                    builder: (context) => IconButton(
                        onPressed: () {
                          bloc.addToCheckInList(
                              id: file.id!, version: file.version!);
                        },
                        icon: Icon(Icons.add_circle_outline,
                            size: DimensionsHelper.radius(context, 3))),
                    fallback: (context) => IconButton(
                        onPressed: () {
                          bloc.removeFromCheckInList(
                              id: file.id!, version: file.version!);
                        },
                        icon: Icon(Icons.cancel,
                            color: ColorsManager.red,
                            size: DimensionsHelper.radius(context, 3))),
                  )
              ],
            )
          ],
        )),
  );
}
