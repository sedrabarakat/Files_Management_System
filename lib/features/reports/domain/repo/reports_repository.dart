import 'package:dartz/dartz.dart';
import 'package:internet_apps/core/domain/error_handler/network_exceptions.dart';
import 'package:internet_apps/features/reports/data/models/report_model.dart';

abstract class ReportsRepository {
  Future<Either<NetworkExceptions, List<ReportModel>>> getReports(
      {required int userId,
      required int fileId,
      required String startDate,
      required String endDate});
}
