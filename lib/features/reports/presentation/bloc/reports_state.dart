import '../../../../core/domain/error_handler/network_exceptions.dart';

abstract class ReportsStates {}

class InitReportsState extends ReportsStates{}


class LoadingGetFileReportsState extends ReportsStates {}
class SuccessGetFileReportsState extends ReportsStates{}
class ErrorGetFileReportsState extends ReportsStates{
  NetworkExceptions error;
  ErrorGetFileReportsState(this.error);
}