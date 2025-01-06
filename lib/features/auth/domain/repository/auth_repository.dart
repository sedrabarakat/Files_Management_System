import 'package:dartz/dartz.dart';
import 'package:internet_apps/core/data/models/base_model.dart';
import 'package:internet_apps/core/domain/error_handler/network_exceptions.dart';
import 'package:internet_apps/features/auth/data/models/user_model.dart';

abstract class AuthRepository{

  Future<Either<NetworkExceptions,UserModel>>login({
  required String email,
  required String password,
  });


  Future<Either<NetworkExceptions,UserModel>>signUp({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String phoneNumber
  });

  Future<Either<NetworkExceptions,BaseModel>>logout();

  Future<Either<NetworkExceptions,String>>setFcm({required String fcmToken});


}