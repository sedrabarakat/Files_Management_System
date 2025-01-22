import 'package:equatable/equatable.dart';

abstract class ReportsEvent extends Equatable {}


class GetFilesReports extends ReportsEvent {
  int userId;
  int fileId;
  String startDate;
  String endDate;

  GetFilesReports(this.userId,this.fileId,this.startDate,this.endDate);

  @override
  List<Object?> get props => [fileId,startDate,endDate];

}