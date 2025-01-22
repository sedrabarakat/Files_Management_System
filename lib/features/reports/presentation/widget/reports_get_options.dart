import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_apps/core/helpers/responsive_helper.dart';
import 'package:internet_apps/core/widgets/custom_dropdown.dart';
import 'package:internet_apps/features/files/presentation/bloc/files_bloc/bloc.dart';
import 'package:internet_apps/features/files/presentation/bloc/files_bloc/bloc_event.dart';
import 'package:internet_apps/features/files/presentation/bloc/files_bloc/bloc_states.dart';
import 'package:internet_apps/features/groups/presentation/Bloc/group_bloc.dart';
import 'package:internet_apps/features/groups/presentation/Bloc/group_event.dart';
import 'package:internet_apps/features/groups/presentation/Bloc/group_state.dart';
import 'package:internet_apps/features/reports/presentation/bloc/reports_bloc.dart';
import 'package:internet_apps/features/reports/presentation/bloc/reports_event.dart';
import '../../../../core/helpers/dimensions_helper.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/utils/date_helper.dart';
import '../../../../core/utils/style_manager.dart';
import '../../../../core/widgets/custom_elevated_button.dart';
import '../../../../core/widgets/custom_text_form_field.dart';

Widget reportLabelText({required BuildContext context}) {
  final isDarkMode = Theme.of(context).brightness == Brightness.dark;
  return Padding(
    padding: EdgeInsets.symmetric(
      vertical: DimensionsHelper.heightPercentage(context, 2),
    ),
    child: Text(
      "files_reports".tr(),
      style: StyleManager.mediumLobsterStyle(
          context: context,
          color: isDarkMode ? ColorsManager.white : ColorsManager.primary,
          fontSize: DimensionsHelper.fontSize(context, 0.5)),
    ),
  );
}

Widget reportsOptions({required BuildContext context}) {
  if (ResponsiveHelper.isDesktop(context))
    return reportsOptionsDesktop(context: context);
  else
    return reportsOptionsMobile(context: context);
}

Widget reportsOptionsDesktop({required BuildContext context}) {
  var fromController = TextEditingController();
  var toController = TextEditingController();
  int? selectedFileId;
  int? userId;
  return Padding(
    padding: EdgeInsets.symmetric(
      vertical: DimensionsHelper.heightPercentage(context, 3),
    ),
    child: Row(
      children: [
        BlocBuilder<GroupBloc,GroupState>(builder: (context,state){
          if(GroupBloc.get(context).groupsNames.isNotEmpty && GroupBloc.get(context).groupsNames!=null) {
            return Expanded(
                child: CustomDropdown(
                    items: GroupBloc.get(context).groupsNames,
                    label: "select_group".tr(),
                    onSelected: (val) {
                      FilesBloc.get(context).add(GetGroupFilesEvent(val));
                      GroupBloc.get(context)
                          .add(GetAllGroupsMembersEvent(groupId: val));
                      
                      print(val);
                    }));
          }
          return const SizedBox();


        }),
        SizedBox(
          width: DimensionsHelper.widthPercentage(context, 1),
        ),
        BlocBuilder<GroupBloc, GroupState>(builder: (context, state) {
          if (GroupBloc.get(context).groupsNames.isNotEmpty) {
            return Expanded(
                child: CustomDropdown(
                    items: GroupBloc.get(context).usersNames,
                    label: "select_user".tr(),
                    onSelected: (val) {
                      userId=val;
                      print(val);
                    }));
          }
          return const SizedBox();
        }),
        SizedBox(
          width: DimensionsHelper.widthPercentage(context, 1),
        ),
        BlocBuilder<FilesBloc,FilesStates>(builder: (context,state){
          if(FilesBloc.get(context).filesIdNameMap.isNotEmpty && state is SuccessGetGroupFilesState) {
            return Expanded(
                flex: 1,
                child: CustomDropdown(
                    items: FilesBloc.get(context).filesIdNameMap,
                    label: "select_file".tr(),
                    onSelected: (val) {
                      selectedFileId = val;
                    }));
          }
          return const SizedBox();
        }),
        SizedBox(
          width: DimensionsHelper.widthPercentage(context, 1),
        ),
        Expanded(
            child: CustomTextFormField(
          textFieldColor: ColorsManager.black,
          controller: fromController,
          inputBorder: StyleManager.withoutBorderFields(),
          filled: true,
          hintText: "start_date".tr(),
          onTap: () {
            showDatePicker(
                    context: context,
                    firstDate: DateTime(2010),
                    lastDate: DateTime(2090))
                .then((value) {
              fromController.text =
                  DateHelper.dateFormatYYMMDD(pickedDate: value.toString());
            });
          },
        )),
        SizedBox(
          width: DimensionsHelper.widthPercentage(context, 1),
        ),
        Expanded(
            child: CustomTextFormField(
          textFieldColor: ColorsManager.black,
          controller: toController,
          inputBorder: StyleManager.withoutBorderFields(),
          filled: true,
          hintText: "end_date".tr(),
          onTap: () {
            showDatePicker(
                    context: context,
                    firstDate: DateTime(2010),
                    lastDate: DateTime(2090))
                .then((value) {
              toController.text =
                  DateHelper.dateFormatYYMMDD(pickedDate: value.toString());
            });
          },
        )),
        SizedBox(
          width: DimensionsHelper.widthPercentage(context, 1),
        ),
        Expanded(
            flex: 1,
            child: Tooltip(
              message: "get_reports_about_file_you_detected".tr(),
              child: CustomElevatedButton(
                  onPressed: () {
                    ReportsBloc.get(context).add(GetFilesReports(
                        userId??1, 1, fromController.text, toController.text));
                  },
                  label: "get_reports".tr()),
            )),
        SizedBox(
          width: DimensionsHelper.widthPercentage(context, 1),
        ),
      ],
    ),
  );
}

Widget reportsOptionsMobile({required BuildContext context}) {
  var fromController = TextEditingController();
  var toController = TextEditingController();
  int? selectedFileId;
  int? userId;
  return Padding(
    padding: EdgeInsets.symmetric(
      vertical: DimensionsHelper.heightPercentage(context, 3),
    ),
    child: Column(
      children: [
        Row(
          children: [
            BlocBuilder<GroupBloc, GroupState>(builder: (context, state) {
              if (GroupBloc.get(context).groupsNames.isNotEmpty) {
                return Expanded(
                    child: CustomDropdown(
                        items: GroupBloc.get(context).groupsNames,
                        label: "select_group".tr(),
                        onSelected: (val) {
                          FilesBloc.get(context).add(GetGroupFilesEvent(val));
                          GroupBloc.get(context)
                              .add(GetAllGroupsMembersEvent(groupId: val));
                          print(val);
                        }));
              }
              return const SizedBox();
            }),
            SizedBox(
              width: DimensionsHelper.widthPercentage(context, 1),
            ),
            BlocBuilder<GroupBloc, GroupState>(builder: (context, state) {
              if (GroupBloc.get(context).groupsNames.isNotEmpty) {
                return Expanded(
                    child: CustomDropdown(
                        items: GroupBloc.get(context).usersNames,
                        label: "select_user".tr(),
                        onSelected: (val) {
                          userId = val;
                          print(val);
                        }));
              }
              return const SizedBox();
            }),
            SizedBox(
              width: DimensionsHelper.widthPercentage(context, 1),
            ),
            BlocBuilder<FilesBloc, FilesStates>(builder: (context, state) {
              if (FilesBloc.get(context).filesIdNameMap.isNotEmpty) {
                return Expanded(
                    child: CustomDropdown(
                        items: FilesBloc.get(context).filesIdNameMap,
                        label: "select_file".tr(),
                        onSelected: (val) {
                          selectedFileId = val;
                        }));
              }
              return const SizedBox();
            }),
          ],
        ),
        SizedBox(
          height: DimensionsHelper.heightPercentage(context, 3),
        ),
        Row(
          children: [
            Expanded(
                child: CustomTextFormField(
              textFieldColor: ColorsManager.black,
              controller: fromController,
              inputBorder: StyleManager.withoutBorderFields(),
              filled: true,
              hintText: "start_date".tr(),
              onTap: () {
                showDatePicker(
                        context: context,
                        firstDate: DateTime(2010),
                        lastDate: DateTime(2090))
                    .then((value) {
                  fromController.text =
                      DateHelper.dateFormatYYMMDD(pickedDate: value.toString());
                });
              },
            )),
            SizedBox(
              width: DimensionsHelper.widthPercentage(context, 1),
            ),
            Expanded(
                child: CustomTextFormField(
              textFieldColor: ColorsManager.black,
              controller: toController,
              inputBorder: StyleManager.withoutBorderFields(),
              filled: true,
              hintText: "end_date".tr(),
              onTap: () {
                showDatePicker(
                        context: context,
                        firstDate: DateTime(2010),
                        lastDate: DateTime(2090))
                    .then((value) {
                  toController.text =
                      DateHelper.dateFormatYYMMDD(pickedDate: value.toString());
                });
              },
            )),
            SizedBox(
              width: DimensionsHelper.widthPercentage(context, 1),
            ),
            Expanded(
                flex: 1,
                child: Tooltip(
                  message: "get_reports_about_file_you_detected".tr(),
                  child: CustomElevatedButton(
                      onPressed: () {
                        ReportsBloc.get(context).add(GetFilesReports(
                            1, 1, fromController.text, toController.text));
                      },
                      label: "get_reports".tr()),
                )),
          ],
        )
      ],
    ),
  );
}
