import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:internet_apps/core/helpers/dimensions_helper.dart';
import 'package:internet_apps/core/theme/colors.dart';
import 'package:internet_apps/core/utils/box_decoration_manager.dart';
import 'package:internet_apps/core/utils/style_manager.dart';
import 'package:internet_apps/features/files/presentation/bloc/files_bloc/bloc.dart';
import 'package:internet_apps/features/files/presentation/bloc/files_bloc/bloc_event.dart';
import '../../../../core/widgets/file_asset.dart';
import '../../data/model/file_model.dart';

Widget fileCell({
  required BuildContext context,
  required int index,
  required FileModel file
}){
  final isDarkMode = Theme.of(context).brightness == Brightness.dark;
  return GestureDetector(
    onTap: (){
      FilesBloc.get(context).add(GetFileEvent(file.id!));
      FilesBloc.get(context).openFile();
    },
    child: Container(
      padding: EdgeInsets.symmetric(
        horizontal: DimensionsHelper.widthPercentage(context, 2),
        vertical:   DimensionsHelper.heightPercentage(context, 4),
      ),
      //height: DimensionsHelper.heightPercentage(context, 20),
      width: DimensionsHelper.widthPercentage(context, 10),
      decoration: BoxDecorationManager.rounded20WithShadow(
        shadowColor: isDarkMode? ColorsManager.black.withOpacity(.3) : null
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          fileAsset(context:context),
          SizedBox(height:  DimensionsHelper.heightPercentage(context, 3),),
          Text("${file.name}",style: StyleManager.boldPoppinsStyle(
            context: context,
            color: ColorsManager.black,
          ),
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          ),
          Text("${file.status}",style: StyleManager.mediumPoppinsStyle(
            context: context,
              color: ColorsManager.black
          ),
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          ),
        ],
      ),


    ),
  );
}