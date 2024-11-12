import 'package:get_it/get_it.dart';
import 'package:internet_apps/features/auth/data/data_source/remote/auth_remote_source.dart';
import 'package:internet_apps/features/auth/data/repository_impl/AuthRepositoryImpl.dart';
import 'package:internet_apps/features/auth/domain/repository/auth_repository.dart';
import 'package:internet_apps/features/auth/domain/usecases/authusecases.dart';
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




}
