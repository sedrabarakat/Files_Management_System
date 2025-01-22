import 'package:dartz/dartz.dart';
import 'package:internet_apps/core/data/data_sources/local.dart';
import 'package:internet_apps/core/data/models/base_model.dart';
import 'package:internet_apps/core/domain/network/dio_services/dio_helper.dart';
import 'package:internet_apps/features/auth/data/data_source/remote/auth_remote_source.dart';
import '../../../../core/domain/error_handler/network_exceptions.dart';
import '../../domain/repository/auth_repository.dart';
import '../models/user_model.dart';

class AuthRepositoryImpl extends AuthRepository {

  AuthRemoteSource authRemoteSource ;

  AuthRepositoryImpl(this.authRemoteSource);

  @override
  Future<Either<NetworkExceptions, UserModel>> login({
    required String email,
    required String password,
  }) async{
    try {
      BaseModel baseModel= await authRemoteSource.login(email: email, password: password);
      UserModel userModel= UserModel.fromJson(baseModel.data['user']);
      DioHelper.setTokens(accessToken: baseModel.data['access_token'],refreshToken: baseModel.data['refresh_token']);
      HiveService.userBox!.put("user", userModel);
      return Right(userModel);
    }
    catch (error) {
      return Left(NetworkExceptions.getException(error));
    }
  }

  @override
  Future<Either<NetworkExceptions, UserModel>> signUp(
      {required String email,
      required String password,
      required String firstName,
      required String lastName,
      required String phoneNumber})async {
    try {
      BaseModel baseModel= await authRemoteSource.signUp(email: email, password: password, firstName: firstName, lastName: lastName, phoneNumber: phoneNumber);
      UserModel userModel=  UserModel.fromJson(baseModel.data['user']);
      DioHelper.setTokens(
          accessToken: baseModel.data['access_token'],
          refreshToken: baseModel.data['refresh_token']);
      return Right(userModel);
    }
    catch (error) {
      return Left(NetworkExceptions.getException(error));
    }
  }

  @override
  Future<Either<NetworkExceptions, BaseModel>> logout() async{
    try {
      BaseModel baseModel= await authRemoteSource.logout();
      DioHelper.removeTokens();
      HiveService.clearHiveData();
      return Right(baseModel);
    }
    catch (error) {
      return Left(NetworkExceptions.getException(error));
    }
  }

  @override
  Future<Either<NetworkExceptions, String>> setFcm({required String fcmToken})async{
    try {
      BaseModel baseModel= await authRemoteSource.setFcmToken(fcmToken: fcmToken);
      return right(baseModel.msg);
    }
    catch (error) {
      return Left(NetworkExceptions.getException(error));
    }
  }
}
