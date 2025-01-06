part of 'auth_bloc.dart';

abstract class AuthState {}

final class AuthInitial extends AuthState {}

// -------------------- login ----------------

class LoadingLoginState extends AuthState {}

class ErrorLoginState extends AuthState {
  final String message;

  ErrorLoginState({required this.message});
}

class SuccessLoginState extends AuthState {

}

// ------------------------- signup ----------------

class LoadingSignupState extends AuthState {}

class ErrorSignupState extends AuthState {
  final String message;

  ErrorSignupState({required this.message});
}

class SuccessSignupState extends AuthState {

}

// -------------------------- logout password -----------

class LoadingLogoutState extends AuthState {}

class ErrorLogoutState extends AuthState {
  final String message;

  ErrorLogoutState({required this.message});
}

class SuccessLogoutState extends AuthState {}


// -------------------------- forgot password -----------

class LoadingForgotPasswordState extends AuthState {}

class ErrorForgotPasswordState extends AuthState {
  final String message;

  ErrorForgotPasswordState({required this.message});
}

class SuccessForgotPasswordState extends AuthState {}

// -------------------------- Set FCM -----------
class LoadingSetFcmState extends AuthState {}

class ErrorSetFcmState extends AuthState {
  final String message;

  ErrorSetFcmState({required this.message});
}

class SuccessSetFcmState extends AuthState {}

