import 'package:flutter/cupertino.dart';
import 'package:internet_apps/features/files/presentation/bloc/files_bloc/bloc.dart';

import '../../../../core/helpers/dimensions_helper.dart';
import '../../../../core/helpers/responsive_helper.dart';
import 'files_grid_cell.dart';

Widget fileGrid({
  required BuildContext context
}){
  FilesBloc bloc=FilesBloc.get(context);
  return GridView.builder(
    padding: EdgeInsets.symmetric(
      horizontal:  DimensionsHelper.widthPercentage(context, 5),
      vertical:  DimensionsHelper.heightPercentage(context, 5)
    ),
    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount:
      ResponsiveHelper.isDesktop(context) ? 4 :
      ResponsiveHelper.isTablet(context) ? 3 :
      ResponsiveHelper.isMobile(context) ? 1 :0
      ,
      mainAxisExtent: DimensionsHelper.heightPercentage(context, 23),
      mainAxisSpacing:  DimensionsHelper.heightPercentage(context, 5),
      crossAxisSpacing: DimensionsHelper.widthPercentage(context, 2),
    ),
    itemCount: bloc.filesList.length,
    itemBuilder: (context, index) {
      return fileCell(context: context,index: index,file: bloc.filesList[index]);
    },
  );
}