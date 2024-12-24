import 'package:dartz/dartz.dart';
import 'package:internet_apps/core/data/models/base_model.dart';

import 'package:internet_apps/core/domain/error_handler/network_exceptions.dart';
import 'package:internet_apps/features/reports/data/data_source/reports_remote_source.dart';

import 'package:internet_apps/features/reports/data/models/report_model.dart';

import '../../domain/repo/reports_repository.dart';
import '../models/reports_list_model.dart';

class ReportsRepositoryImpl extends ReportsRepository {
  ReportsRemoteSource remoteSource;
  ReportsRepositoryImpl(this.remoteSource);

  @override
  Future<Either<NetworkExceptions, List<ReportModel>>> getReports(
      {required int userId,
      required int fileId,
      required String startDate,
      required String endDate})async {
    try {
      BaseModel baseModel=await remoteSource.getReports(userId: userId, fileId: fileId, startDate: startDate, endDate: endDate);
      List<ReportModel> reportsList=ReportsListModel.getList(baseModel.data);
      return right(reportsList);
    }
    catch (error) {
      return left(NetworkExceptions.getException(error));
    }
  }
}
