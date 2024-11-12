import 'package:dartz/dartz.dart';
import 'package:internet_apps/features/auth/data/data_source/remote/auth_remote_source.dart';
import 'package:internet_apps/features/auth/data/models/api_response.dart';
import '../../../../core/domain/error_handler/network_exceptions.dart';
import '../../domain/repository/auth_repository.dart';
import '../models/user_model.dart';

class AuthRepositoryImpl extends AuthRepository {

  AuthRemoteSource authRemoteSource ;

  AuthRepositoryImpl(this.authRemoteSource);

  Future<Either<NetworkExceptions, UserModel>> login({
    required String email,
    required String password,
  }) async{
    try {
      ApiResponse apiResponse= await authRemoteSource.login(email: email, password: password);
      UserModel userModel=apiResponse.user;
      return Right(userModel);
    }
    catch (error) {
      return Left(NetworkExceptions.getException(error));
    }
  }

  Future<Either<NetworkExceptions, UserModel>> signUp(
      {required String email,
      required String password,
      required String firstName,
      required String lastName,
      required String phoneNumber})async {
    try {
      ApiResponse apiResponse= await authRemoteSource.signUp(email: email, password: password, firstName: firstName, lastName: lastName, phoneNumber: phoneNumber);
      UserModel userModel=apiResponse.user;
      return Right(userModel);
    }
    catch (error) {
      return Left(NetworkExceptions.getException(error));
    }
  }
}
