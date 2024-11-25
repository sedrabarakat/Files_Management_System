import 'package:get_it/get_it.dart';
import 'package:internet_apps/features/auth/data/data_source/remote/auth_remote_source.dart';
import 'package:internet_apps/features/auth/data/repository_impl/AuthRepositoryImpl.dart';
import 'package:internet_apps/features/auth/domain/repository/auth_repository.dart';
import 'package:internet_apps/features/auth/domain/usecases/authusecases.dart';
import 'package:internet_apps/features/groups/data/datasources/group_remote_data.dart';
import 'package:internet_apps/features/groups/data/repositories/groups_repository_imp.dart';
import 'package:internet_apps/features/groups/domain/usecases/create_group_usecase.dart';
import 'package:internet_apps/features/groups/domain/usecases/get_all_groups_usecase.dart';
import 'package:internet_apps/features/groups/domain/usecases/get_members_usecase.dart';
import 'package:internet_apps/features/groups/presentation/Bloc/group_bloc.dart';
import '../../features/groups/domain/repositories/groups_repository.dart';
import '../domain/network/bloc/network_bloc.dart';
import '../domain/network/dio_services/dio_helper.dart';
import '../domain/network/network_info.dart';
import '../domain/network/services/api_service.dart';
import '../domain/network/services/api_services_impl.dart';
import '../domain/network/services/dio_client.dart';

final GetIt getIt = GetIt.instance;

Future<void> locatorSetUp() async {

  //core
  getIt.registerSingleton<DioClient>(DioClient());
  //api services
  getIt.registerLazySingleton<ApiServices>(
      () => ApiServicesImp(DioHelper().dio));
  // network
  getIt.registerFactory(() => NetworkBloc(getIt<NetworkInfoImpl>()));
  getIt.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl());

  //Bloc
  getIt.registerFactory(
      () => GroupBloc(allGroupsUsecase: getIt(), createGroupUsecase: getIt(),membersUsecase: getIt()));

  //usecase
  getIt.registerLazySingleton(
      () => GetAllGroupsUsecase(groupsRepository: getIt()));
  getIt.registerLazySingleton(
      () => CreateGroupUsecase(groupsRepository: getIt()));
  getIt.registerLazySingleton(
      () => GetMembersUsecase(groupsRepository: getIt()) );

  //repo
  getIt.registerLazySingleton<GroupsRepository>(() =>
      GroupsRepositoryImp(groupRemoteData: getIt(), networkInfo: getIt()));

  //services
  getIt.registerLazySingleton<GroupRemoteData>(
      () => GroupRemoteDataImp(apiServices: getIt()));

  //>>>>>>>>>>>>>>>>>>>>>>>Auth<<<<<<<<<<<<<<<<<<<<<<<<
  getIt.registerLazySingleton<AuthRemoteSource>(
      () => AuthRemoteSourceImpl(getIt<ApiServices>()));

  getIt.registerLazySingleton<AuthRepository>(
      () => AuthRepositoryImpl(getIt<AuthRemoteSource>()));

  getIt.registerLazySingleton<AuthUseCase>(
      () => AuthUseCase(getIt<AuthRepository>()));
}
