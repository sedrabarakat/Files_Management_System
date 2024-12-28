import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:internet_apps/core/theme/colors.dart';
import 'package:internet_apps/core/utils/box_decoration_manager.dart';
import 'package:internet_apps/core/utils/date_helper.dart';
import 'package:internet_apps/core/utils/style_manager.dart';
import 'package:internet_apps/features/reports/data/models/report_model.dart';
import 'package:internet_apps/features/reports/presentation/bloc/reports_bloc.dart';
import '../../../../core/helpers/dimensions_helper.dart';

Widget reportsList({required BuildContext context}) {
  ReportsBloc bloc = ReportsBloc.get(context);
  return ListView.separated(
      padding: EdgeInsets.symmetric(
        horizontal: DimensionsHelper.widthPercentage(context, 1),
          vertical: DimensionsHelper.heightPercentage(context, 3)),
      itemBuilder: (context, index) =>
          reportCell(context: context, report: bloc.reportsList[index]),
      separatorBuilder: (context, index) =>
          SizedBox(height: DimensionsHelper.heightPercentage(context, 3)),
      itemCount: bloc.reportsList.length);
}

Widget reportCell({required context, required ReportModel report}) {
  final isDarkMode = Theme.of(context).brightness == Brightness.dark;
  return Container(
    padding: EdgeInsets.symmetric(
        horizontal: DimensionsHelper.widthPercentage(context, 3),
        vertical: DimensionsHelper.heightPercentage(context, 4)),
    decoration: BoxDecorationManager.rounded20WithShadow(
      shadowColor: isDarkMode ? ColorsManager.basicDarkBackground : ColorsManager.primary.withOpacity(.35),
      color:  isDarkMode ? ColorsManager.primaryDark2 : ColorsManager.white
    ),
    child: SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              paddingText(
                text: "file_name".tr(),
                context: context,
              ),
              paddingText(
                text: "version".tr(),
                context: context,
              ),
              paddingText(
                text: "user_name".tr(),
                context: context,
              ),
              paddingText(
                text: "edit_type".tr(),
                context: context,
              ),
              paddingText(
                text: "edit_details".tr(),
                context: context,
              ),
              paddingText(
                text: "edit_date".tr(),
                context: context,
              ),
              paddingText(
                text: "edit_time".tr(),
                context: context,
              ),
            ],
          ), //keys
          SizedBox(
            width: DimensionsHelper.widthPercentage(context, 4),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              paddingText(
                  text: report.fileName,
                  context: context,
                  color: isDarkMode ? ColorsManager.white : ColorsManager.black),
              paddingText(
                  text: "${report.fileVersion}",
                  context: context,
                  color: isDarkMode ? ColorsManager.white : ColorsManager.black),
              paddingText(
                  text: report.userName,
                  context: context,
                  color: isDarkMode ? ColorsManager.white : ColorsManager.black),
              paddingText(
                  text: report.action,
                  context: context,
                  color: isDarkMode ? ColorsManager.white : ColorsManager.black),
              paddingText(
                  text: report.details,
                  context: context,
                  color: isDarkMode ? ColorsManager.white : ColorsManager.black),
              paddingText(
                  text: DateHelper.dateFormatYYMMDD(pickedDate: report.timestamp),
                  context: context,
                  color: isDarkMode ? ColorsManager.white : ColorsManager.black),
              paddingText(
                  text: DateHelper.dateFormatHHMMSS(pickedDate: report.timestamp),
                  context: context,
                  color: isDarkMode ? ColorsManager.white : ColorsManager.black),
            ],
          ), //ke //values
        ],
      ),
    ),
  );
}

Widget paddingText({required String text, required context, Color? color}) {
  return Padding(
    padding:
        EdgeInsets.only(bottom: DimensionsHelper.heightPercentage(context, 1)),
    child: Text(
      text,
      style: StyleManager.mediumPoppinsStyle(
          context: context,
          color: color ?? ColorsManager.gray),
      overflow: TextOverflow.ellipsis,
      maxLines: 2,
    ),
  );
}
