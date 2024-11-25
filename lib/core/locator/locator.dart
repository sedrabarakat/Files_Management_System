import 'package:get_it/get_it.dart';
import 'package:internet_apps/features/auth/data/data_source/remote/auth_remote_source.dart';
import 'package:internet_apps/features/auth/data/repository_impl/AuthRepositoryImpl.dart';
import 'package:internet_apps/features/auth/domain/repository/auth_repository.dart';
import 'package:internet_apps/features/auth/domain/usecases/authusecases.dart';
import 'package:internet_apps/features/files/data/data_source/remote.dart';
import 'package:internet_apps/features/files/data/repo_impl/files_repository_impl.dart';
import 'package:internet_apps/features/files/domain/repo/files_repository.dart';
import 'package:internet_apps/features/files/domain/usecases/files_usecases.dart';
import '../domain/network/bloc/network_bloc.dart';
import '../domain/network/dio_services/dio_helper.dart';
import '../domain/network/network_info.dart';
import '../domain/network/services/api_service.dart';
import '../domain/network/services/api_services_impl.dart';


final GetIt getIt = GetIt.instance;

Future<void> locatorSetUp() async {
  //api services
  getIt.registerLazySingleton<ApiServices>(
          ()=>ApiServicesImp(DioHelper().dio));
  // network 
  getIt.registerFactory(() => NetworkBloc(getIt<NetworkInfoImpl>()));
  getIt.registerLazySingleton(() => NetworkInfoImpl());

  //>>>>>>>>>>>>>>>>>>>>>>>Auth<<<<<<<<<<<<<<<<<<<<<<<<
  getIt.registerLazySingleton<AuthRemoteSource>(()=>AuthRemoteSourceImpl(getIt<ApiServices>()));

  getIt.registerLazySingleton<AuthRepository>(()=>AuthRepositoryImpl(getIt<AuthRemoteSource>()));

  getIt.registerLazySingleton<AuthUseCase>(()=>AuthUseCase(getIt<AuthRepository>()));


  //>>>>>>>>>>>>>>>>>>>>>>>Files<<<<<<<<<<<<<<<<<<<<<<<<
  getIt.registerLazySingleton<FilesRemoteSource>(()=>FilesRemoteSourceImpl(getIt<ApiServices>()));

  getIt.registerLazySingleton<FileRepo>(()=>FileRepoImpl(getIt<FilesRemoteSource>()));

  getIt.registerLazySingleton<FilesUseCases>(()=>FilesUseCases(getIt<FileRepo>()));




}
