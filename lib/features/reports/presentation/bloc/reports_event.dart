import 'package:equatable/equatable.dart';

abstract class ReportsEvent extends Equatable {}


class GetFilesReports extends ReportsEvent {

  int fileId;
  String startDate;
  String endDate;

  GetFilesReports(this.fileId,this.startDate,this.endDate);

  @override
  List<Object?> get props => [fileId,startDate,endDate];

}