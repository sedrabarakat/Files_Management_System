import 'package:internet_apps/core/domain/error_handler/network_exceptions.dart';

abstract class FilesStates {}

class InitFilesStates extends FilesStates {}

class ToggleFileState extends FilesStates{}

class LoadingGetGroupFilesState extends FilesStates {}
class SuccessGetGroupFilesState extends FilesStates{}
class ErrorGetGroupFilesState extends FilesStates{
  NetworkExceptions error;
  ErrorGetGroupFilesState(this.error);
}

class LoadingGetFilesState extends FilesStates {}
class SuccessGetFilesState extends FilesStates{}
class ErrorGetFilesState extends FilesStates{
  NetworkExceptions error;
  ErrorGetFilesState(this.error);
}

class LoadingCreateFilesState extends FilesStates {}
class SuccessCreateFilesState extends FilesStates{
  String msg;
  SuccessCreateFilesState(this.msg);
}
class ErrorCreateFilesState extends FilesStates{
  NetworkExceptions error;
  ErrorCreateFilesState(this.error);
}

class LoadingSaveFilesState extends FilesStates {}
class SuccessSaveFilesState extends FilesStates{
  String msg;
  SuccessSaveFilesState(this.msg);
}


class ErrorSaveFilesState extends FilesStates{
  NetworkExceptions error;
  ErrorSaveFilesState(this.error);
}

class LoadingDownloadFilesState extends FilesStates {}
class SuccessDownloadFilesState extends FilesStates{}
class ErrorDownloadFilesState extends FilesStates{
  NetworkExceptions error;
  ErrorDownloadFilesState(this.error);
}

class LoadingDeleteFilesState extends FilesStates {}
class SuccessDeleteFilesState extends FilesStates{
String msg;
SuccessDeleteFilesState(this.msg);
}
class ErrorDeleteFilesState extends FilesStates{
  NetworkExceptions error;
  ErrorDeleteFilesState(this.error);
}

class LoadingSearchFilesState extends FilesStates {}
class SuccessSearchFilesState extends FilesStates{}
class ErrorSearchFilesState extends FilesStates{
  NetworkExceptions error;
  ErrorSearchFilesState(this.error);
}

class LoadingCheckInFilesState extends FilesStates {}
class SuccessCheckInFilesState extends FilesStates{}
class ErrorCheckInFilesState extends FilesStates{
  NetworkExceptions error;
  ErrorCheckInFilesState(this.error);
}

class LoadingGetFilesDifferenceState extends FilesStates {}
class SuccessGetFilesDifferenceState extends FilesStates{}
class ErrorGetFilesDifferenceState extends FilesStates{
  NetworkExceptions error;
  ErrorGetFilesDifferenceState(this.error);
}

class ApproveBookFilesState extends FilesStates {}
class CancelBookFilesState extends FilesStates{}


class AddFilesToListState extends FilesStates {}
class RemoveFilesFromListState extends FilesStates {}

class OpenFilesDifferenceDialogState extends FilesStates{}