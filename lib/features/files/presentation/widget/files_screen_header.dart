import 'package:flutter/cupertino.dart';

import '../../../../core/helpers/dimensions_helper.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/utils/style_manager.dart';
import '../../../../core/widgets/custom_elevated_button.dart';
import '../../../../core/widgets/custom_text_form_field.dart';
import '../bloc/files_bloc/bloc.dart';
import '../bloc/files_bloc/bloc_event.dart';

Widget filesScreenHeader({required BuildContext context}) {
  FilesBloc bloc = FilesBloc.get(context);
  return Row(
    children: [
      Padding(
        padding: EdgeInsets.symmetric(
            vertical: DimensionsHelper.heightPercentage(context, 3),
            horizontal: DimensionsHelper.widthPercentage(context, 5)),
        child: Text(
          "Group Files",
          style: StyleManager.mediumLobsterStyle(
              context: context,
              color: ColorsManager.primary,
              fontSize: DimensionsHelper.fontSize(context, 0.5)),
        ),
      ),
      Expanded(
          flex: 2,
          child: CustomTextFormField(
            onChanged: (val) {
              bloc.add(SearchFilesEvent(val));
            },
            inputBorder: StyleManager.withoutBorderFields(),
            filled: true,
            hintText: "Search",
          )),
      SizedBox(
        width: DimensionsHelper.widthPercentage(context, 2),
      ),
      Expanded(
          flex: 1,
          child: CustomElevatedButton(
              onPressed: () {
                bloc.pickFile().then((v) {
                  bloc.add(CreateFileEvent(groupId: bloc.groupId!));
                });
              },
              label: "Add File")),
      SizedBox(
        width: DimensionsHelper.widthPercentage(context, 1),
      ),
      if (!bloc.isBookFile)
        Expanded(
            flex: 1,
            child: CustomElevatedButton(
                onPressed: () {
                  bloc.approveBookFile();
                },
                label: "Book Files")),
      if (bloc.isBookFile)
        Expanded(
            flex: 1,
            child: CustomElevatedButton(
                onPressed: () {
                  bloc.add(CheckInFilesEvent());
                  bloc.add(GetGroupFilesEvent(bloc.groupId!));
                },
                label: "Check In Files")),
        SizedBox(
        width: DimensionsHelper.widthPercentage(context, 1),
      ),
      if (bloc.isBookFile)
        Expanded(
            flex: 1,
            child: CustomElevatedButton(
                buttonColor: ColorsManager.red,
                onPressed: () {
                  bloc.cancelCheckIn();
                },
                label: "Cancel")),
      SizedBox(width: DimensionsHelper.radius(context, 3)),
    ],
  );
}
