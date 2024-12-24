import 'package:dartz/dartz.dart';
import 'package:internet_apps/features/reports/domain/repo/reports_repository.dart';
import '../../../../core/domain/error_handler/network_exceptions.dart';
import '../../data/models/report_model.dart';

class ReportsUseCases{
  ReportsRepository reportsRepository;

  ReportsUseCases(this.reportsRepository);

  Future<Either<NetworkExceptions, List<ReportModel>>> getReports(
      {required int userId,
        required int fileId,
        required String startDate,
        required String endDate}){
    return reportsRepository.getReports(userId: userId, fileId: fileId, startDate: startDate, endDate: endDate);
  }
}