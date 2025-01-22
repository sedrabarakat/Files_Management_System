import 'dart:typed_data';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_apps/core/theme/colors.dart';
import 'package:internet_apps/core/utils/style_manager.dart';
import 'package:internet_apps/features/reports/data/models/report_model.dart';
import 'package:internet_apps/features/reports/presentation/bloc/reports_bloc.dart';
import 'package:internet_apps/features/reports/presentation/bloc/reports_state.dart';
import '../../../../core/helpers/dimensions_helper.dart';
import '../../../../core/locator/locator.dart';
import '../widget/reports_get_options.dart';
import '../widget/reports_list.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:universal_html/html.dart' as html;

class ReportsListScreen extends StatelessWidget {
  const ReportsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context) => ReportsBloc(getIt()),
        child: BlocConsumer<ReportsBloc, ReportsStates>(
          listener: (context, state) {},
          builder: (context, state) {
            return Padding(
              padding: EdgeInsets.symmetric(
                  vertical: DimensionsHelper.heightPercentage(context, 3),
                  horizontal: DimensionsHelper.widthPercentage(context, 5)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  reportLabelText(context: context),
                  Text(
                    "report_selection_phrase".tr(),
                    style: StyleManager.mediumPoppinsStyle(
                        context: context, color: ColorsManager.gray),
                  ),
                  if (state is SuccessGetFileReportsState &&
                      ReportsBloc.get(context).reportsList.isNotEmpty)
                    IconButton(
                        icon: const Icon(Icons.download),
                        onPressed: () {
                          exportToPDF(ReportsBloc.get(context).reportsList);
                        }),
                  reportsOptions(context: context),
                  if (ReportsBloc.get(context).reportsList.isNotEmpty)
                    Expanded(child: reportsList(context: context)),
                  if (ReportsBloc.get(context).reportsList.isEmpty &&
                      state is SuccessGetFileReportsState)
                    Padding(
                      padding: EdgeInsets.symmetric(
                          horizontal:
                              DimensionsHelper.widthPercentage(context, 30),
                          vertical:
                              DimensionsHelper.heightPercentage(context, 25)),
                      child: Text(
                        "theres_no_reports".tr(),
                        style: StyleManager.mediumPoppinsStyle(
                            context: context, color: ColorsManager.gray),
                      ),
                    )
                ],
              ),
            );
          },
        ));
  }
}

Future<void> exportToPDF(List<ReportModel> reports) async {
  final pdf = pw.Document();
  pdf.addPage(
    pw.Page(
      build: (pw.Context context) {
        return pw.Column(
          children: [
            pw.Text('reports', style: const pw.TextStyle(fontSize: 24)),
            pw.SizedBox(height: 20),
            pw.Table(
              border: pw.TableBorder.all(),
              children: [
                pw.TableRow(
                  children: reports.first.toJson().keys.map((header) {
                    return pw.Padding(
                      padding: const pw.EdgeInsets.all(8.0),
                      child: pw.Text(
                        header,
                        style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
                      ),
                    );
                  }).toList(),
                ),
                ...reports.map((report) {
                  return pw.TableRow(
                    children: report.toJson().values.map((value) {
                      return pw.Padding(
                        padding: const pw.EdgeInsets.all(8.0),
                        child: pw.Text(value.toString()),
                      );
                    }).toList(),
                  );
                }).toList(),
              ],
            ),
          ],
        );
      },
    ),
  );

  final Uint8List bytes = await pdf.save();

  final blob = html.Blob([bytes]);
  final url = html.Url.createObjectUrlFromBlob(blob);
  final anchor = html.AnchorElement(href: url)
    ..target = 'blank'
    ..download = 'report.pdf'
    ..click();
  html.Url.revokeObjectUrl(url);
}
