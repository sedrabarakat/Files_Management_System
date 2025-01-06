import 'package:dartz/dartz.dart';
import 'package:internet_apps/features/auth/domain/repository/auth_repository.dart';

import '../../../../core/data/models/base_model.dart';
import '../../../../core/domain/error_handler/network_exceptions.dart';
import '../../data/models/user_model.dart';

class AuthUseCase {
  AuthRepository authRepository;

  AuthUseCase(this.authRepository);

  Future<Either<NetworkExceptions, UserModel>> login({
    required String email,
    required String password,
  }) async {
    return await authRepository.login(email: email, password: password);
  }

  Future<Either<NetworkExceptions, UserModel>> signUp(
      {required String email,
      required String password,
      required String firstName,
      required String lastName,
      required String phoneNumber}) async {
    return await authRepository.signUp(
        email: email,
        password: password,
        firstName: firstName,
        lastName: lastName,
        phoneNumber: phoneNumber);
  }
  Future<Either<NetworkExceptions,BaseModel>>logout(){
    return authRepository.logout();
  }

  Future<Either<NetworkExceptions,String>>setFcm({required String fcmToken}){
    return authRepository.setFcm(fcmToken: fcmToken);
  }
}
