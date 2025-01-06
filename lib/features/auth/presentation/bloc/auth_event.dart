import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable {}

class LoginEvent extends AuthEvent {
  final String email, password;

  LoginEvent({required this.email, required this.password});

  @override
  List<Object?> get props => [email, password];
}

class SignupEvent extends AuthEvent {
  final String email, mobile, password,firstName,lastName,phoneNumber;


  SignupEvent(this.email, this.mobile, this.password, this.firstName,
      this.lastName, this.phoneNumber);

  @override
  List<Object?> get props => [firstName,lastName, email, mobile, password,phoneNumber];
}


class LogoutEvent extends AuthEvent {

  @override
  List<Object?> get props => [];
}

class SetFcmEvent extends AuthEvent {

  @override
  List<Object?> get props => [];
}



