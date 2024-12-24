import 'package:internet_apps/features/reports/data/models/report_model.dart';

class ReportsListModel {
  static List<ReportModel> getList(List<dynamic> jsonList) {
    return jsonList
        .map((json) => ReportModel.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
