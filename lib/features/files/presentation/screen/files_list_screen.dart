import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_apps/core/domain/error_handler/network_exceptions.dart';
import 'package:internet_apps/core/helpers/responsive_helper.dart';
import 'package:internet_apps/features/files/presentation/bloc/files_bloc/bloc.dart';
import 'package:internet_apps/features/files/presentation/bloc/files_bloc/bloc_states.dart';
import 'package:internet_apps/features/files/presentation/widget/file_label.dart';
import '../../../../core/utils/toast_helper.dart';
import '../widget/file_grid.dart';
import '../widget/files_screen_header.dart';

class FilesListScreen extends StatelessWidget {
  const FilesListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<FilesBloc, FilesStates>(
      listener: (context, state) {
        if(state is ErrorCheckInFilesState){
          ToastHelper.notificationToast(title: "cannot Check In File",
              body: NetworkExceptions.getErrorMessage(state.error));
        }


      },
      builder: (context, state) {
        if(ResponsiveHelper.isDesktop(context))
          return Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    filesScreenHeader(context:context),
                    Expanded(child: fileGrid(context: context)),
                  ],
                ),
              ),
              if (FilesBloc.get(context).isOpened) fileLabel(context: context)
            ],
          );
        else
          return Stack(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  filesScreenHeader(context:context),
                  Expanded(child: fileGrid(context: context)),
                ],
              ),
              if (FilesBloc.get(context).isOpened)
                Center(
                    child: fileLabel(context: context))
            ],
          );
      },

    );
  }
}
//ConditionalBuilder(
//             condition: FilesBloc.get(context).filesList.isNotEmpty,
//             builder: (context) =>
//             fallback: (context) => Image.asset(
//                   "assets/animation/file_loading.gif",
//                   height: DimensionsHelper.heightPercentage(context, 50),
//                   width: DimensionsHelper.widthPercentage(context, 50),
//                 ));
