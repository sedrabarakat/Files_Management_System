import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_apps/core/widgets/custom_dropdown.dart';
import 'package:internet_apps/features/files/presentation/bloc/files_bloc/bloc.dart';
import 'package:internet_apps/features/files/presentation/bloc/files_bloc/bloc_event.dart';
import 'package:internet_apps/features/files/presentation/bloc/files_bloc/bloc_states.dart';
import 'package:internet_apps/features/groups/presentation/Bloc/group_bloc.dart';
import 'package:internet_apps/features/groups/presentation/Bloc/group_state.dart';
import 'package:internet_apps/features/reports/presentation/bloc/reports_bloc.dart';
import 'package:internet_apps/features/reports/presentation/bloc/reports_event.dart';
import '../../../../core/helpers/dimensions_helper.dart';
import '../../../../core/theme/colors.dart';
import '../../../../core/utils/date_helper.dart';
import '../../../../core/utils/style_manager.dart';
import '../../../../core/widgets/custom_elevated_button.dart';
import '../../../../core/widgets/custom_text_form_field.dart';

Widget reportLabelText({
  required BuildContext context
}){
  return Padding(
    padding: EdgeInsets.symmetric(
        vertical: DimensionsHelper.heightPercentage(context, 1),
    ),
    child: Text(
      "Files Reports",
      style: StyleManager.mediumLobsterStyle(
          context: context,
          color: ColorsManager.primary,
          fontSize: DimensionsHelper.fontSize(context, 0.5)),
    ),
  );
}



Widget reportsOptions({
  required BuildContext context
}){
  var fromController=TextEditingController();
  var toController=TextEditingController();
  int ? selectedFileId;
  return Padding(
    padding: EdgeInsets.symmetric(
        vertical: DimensionsHelper.heightPercentage(context, 3),
        ),
    child: Row(
      children: [
        BlocBuilder<GroupBloc,GroupState>(builder: (context,state){
          if(GroupBloc.get(context).groupsNames.isNotEmpty) {
            return Expanded(
                child: CustomDropdown(
                    items: GroupBloc.get(context).groupsNames,
                    label: "Select Group",
                    onSelected: (val){
                      FilesBloc.get(context).add(GetGroupFilesEvent(val));
                      print(val);
                    }));
          }
          return const SizedBox();
        }),
        SizedBox(
          width: DimensionsHelper.widthPercentage(context, 1),
        ),
        BlocBuilder<FilesBloc,FilesStates>(builder: (context,state){
          if(FilesBloc.get(context).filesIdNameMap.isNotEmpty) {
            return Expanded(
              flex: 2,
                child: CustomDropdown(
                    items: FilesBloc.get(context).filesIdNameMap,
                    label: "Select File",
                    onSelected: (val) {
                      selectedFileId=val;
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
              hintText: "Start Date",
              onTap: (){
                showDatePicker(
                    context: context,
                    firstDate: DateTime(2010),
                    lastDate:  DateTime(2090)
                ).then((value){
                  fromController.text=DateHelper.dateFormatYYMMDD(pickedDate: value.toString());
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
              hintText: "End Date",
              onTap: (){
                showDatePicker(
                    context: context,
                    firstDate: DateTime(2010),
                    lastDate:  DateTime(2090)
                ).then((value){
                  toController.text=DateHelper.dateFormatYYMMDD(pickedDate: value.toString());
                });
              },
            )),
        SizedBox(
          width: DimensionsHelper.widthPercentage(context, 1),
        ),
        Expanded(
            flex: 1,
            child: CustomElevatedButton(
                buttonColor: ColorsManager.primary,
                onPressed: () {
                  ReportsBloc.get(context).add(
                    GetFilesReports(1, fromController.text, toController.text)
                  );
                },
                label: "Get Reports")),
        SizedBox(
          width: DimensionsHelper.widthPercentage(context, 1),
        ),
       ],
    ),
  );
}