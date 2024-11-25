import 'package:conditional_builder_null_safety/conditional_builder_null_safety.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_apps/core/helpers/dimensions_helper.dart';
import 'package:internet_apps/core/locator/locator.dart';
import 'package:internet_apps/features/files/domain/usecases/files_usecases.dart';
import 'package:internet_apps/features/files/presentation/bloc/files_bloc/bloc.dart';
import 'package:internet_apps/features/files/presentation/bloc/files_bloc/bloc_event.dart';
import 'package:internet_apps/features/files/presentation/bloc/files_bloc/bloc_states.dart';
import 'package:internet_apps/features/files/presentation/widget/file_label.dart';
import 'package:lottie/lottie.dart';
import '../widget/file_grid.dart';

class FilesListScreen extends StatelessWidget {
  const FilesListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (BuildContext context) =>
      FilesBloc(getIt())
        ..add(GetGroupFilesEvent(3)),
      child: BlocConsumer<FilesBloc, FilesStates>(
        listener: (context, state) {},
        builder: (context, state) {
          return ConditionalBuilder(
              condition: FilesBloc
                  .get(context)
                  .filesList.isNotEmpty,
              builder: (context) =>
                  Row(
                    children: [
                      Expanded(child: fileGrid(context: context)),
                      if(FilesBloc.get(context).isOpened) fileLabel(context: context)
                    ],
                  ),
              fallback: (context) =>
                  Image.asset("assets/animation/file_loading.gif",
                  height: DimensionsHelper.heightPercentage(context, 50),
                    width: DimensionsHelper.widthPercentage(context, 50),
                  )
                  );
        },
      ),

    );
  }

}