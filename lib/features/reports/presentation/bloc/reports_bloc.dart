import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_apps/features/reports/data/models/report_model.dart';
import 'package:internet_apps/features/reports/domain/usecase/reports_usecases.dart';
import 'package:internet_apps/features/reports/presentation/bloc/reports_event.dart';
import 'package:internet_apps/features/reports/presentation/bloc/reports_state.dart';
import '../../../../core/data/data_sources/local.dart';

class ReportsBloc extends Bloc<ReportsEvent, ReportsStates> {
  ReportsUseCases reportsUseCases;

  ReportsBloc(this.reportsUseCases) : super(InitReportsState()) {
    on<GetFilesReports>(getReports);
  }

  static ReportsBloc get(context) => BlocProvider.of(context);

  List<ReportModel> reportsList = [];

  Future<void> getReports(
      GetFilesReports event, Emitter<ReportsStates> emit) async {
    emit(LoadingGetFileReportsState());
    await reportsUseCases
        .getReports(
            userId: HiveService.userBox!.get('user')!.id,
            fileId: event.fileId,
            startDate: event.startDate,
            endDate: event.endDate)
        .then((value) {
      value.fold((error) {
        emit(ErrorGetFileReportsState(error));
      }, (reports) {
        reportsList = reports;
        emit(SuccessGetFileReportsState());
      });
    });
  }
}
