import 'package:internet_apps/core/data/models/base_model.dart';
import 'package:internet_apps/core/domain/api/api_config.dart';
import 'package:internet_apps/core/domain/network/services/api_service.dart';

abstract class ReportsRemoteSource {
  Future<BaseModel> getReports(
      {required int userId,
      required int fileId,
      required String startDate,
      required String endDate});
}

class ReportsRemoteSourceImpl extends ReportsRemoteSource {
  ApiServices apiServices;

  ReportsRemoteSourceImpl(this.apiServices);

  @override
  Future<BaseModel> getReports(
      {required int userId,
      required int fileId,
      required String startDate,
      required String endDate}) async {
    final response = await apiServices.get(ApiConfig.reports, queryParams: {
      "user_id": userId,
      "file_id": fileId,
      "start_date": startDate,
      "end_date": endDate
    });
    return BaseModel(data: response['data'],msg: response['message'],result: response['success']);
  }
}
