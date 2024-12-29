import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:internet_apps/core/helpers/responsive_helper.dart';
import '../../../../core/helpers/dimensions_helper.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/utils/style_manager.dart';
import '../../../../core/widgets/custom_elevated_button.dart';
import '../../../../core/widgets/custom_text_form_field.dart';
import '../bloc/files_bloc/bloc.dart';
import '../bloc/files_bloc/bloc_event.dart';

Widget filesScreenHeader({required BuildContext context}) {
  FilesBloc bloc = FilesBloc.get(context);
  final isDarkMode = Theme.of(context).brightness == Brightness.dark;
  return Row(
    children: [
      if(!ResponsiveHelper.isMobile(context))
      Padding(
        padding: EdgeInsets.symmetric(
            vertical: DimensionsHelper.heightPercentage(context, 3),
            horizontal: DimensionsHelper.widthPercentage(context, 4)),
        child: Text(
          "group_files".tr(),
          style: StyleManager.mediumLobsterStyle(
              context: context,
              color: isDarkMode ? ColorsManager.white : ColorsManager.primary,
              fontSize: DimensionsHelper.fontSize(context, 0.5)),
        ),
      ),
      if(ResponsiveHelper.isMobile(context))  SizedBox(width: DimensionsHelper.widthPercentage(context, 2),),
      Expanded(
          flex: 2,
          child: CustomTextFormField(
            onChanged: (val) {
              bloc.add(SearchFilesEvent(val));
            },
            inputBorder: StyleManager.withoutBorderFields(),
            filled: true,
            hintText: "search".tr(),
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
              label: "add_file".tr())),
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
                label: "book_files".tr())),
      if (bloc.isBookFile)
        Expanded(
            flex: 1,
            child: CustomElevatedButton(
                onPressed: () {
                  bloc.add(CheckInFilesEvent());
                  bloc.add(GetGroupFilesEvent(bloc.groupId!));
                },
                label: "submit_book".tr())),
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
                label: "cancel".tr()
            )),
      SizedBox(width: DimensionsHelper.radius(context, 2)),
    ],
  );
}
