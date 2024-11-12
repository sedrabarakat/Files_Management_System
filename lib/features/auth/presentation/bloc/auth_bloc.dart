import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/domain/error_handler/network_exceptions.dart';
import '../../domain/usecases/authusecases.dart';
import 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {


  AuthUseCase authUseCase;

  AuthBloc(this.authUseCase) : super(AuthInitial()) {
    on<LoginEvent>(loginFunction);
    on<SignupEvent>(signUpFunction);
    /*
    on<ChangePasswordEvent>(_changePasswordFunction);
    on<EditAccountEvent>(_editAccountFunction);
    on<ForgotPasswordEvent>(_forgotPasswordFunction);
    on<VerifyCodeEvent>(_verifyCodeFunction);*/
  }

  static AuthBloc get(context)=>BlocProvider.of(context);


  Future<void> loginFunction(
      LoginEvent event, Emitter<AuthState> emit) async {
    emit(LoadingLoginState());
    final result = await authUseCase.login(password: event.password,email: event.email);
    result.fold(
      (failure) {
        print(failure.toString());
        emit(ErrorLoginState(message: NetworkExceptions.getErrorMessage(failure)));
      },
      (user) {
      emit(SuccessLoginState());
      },
    );
  }

  Future<void> signUpFunction(
      SignupEvent event, Emitter<AuthState> emit) async {
    emit(LoadingSignupState());
    final result = await authUseCase.signUp(password: event.password,email: event.email,
      firstName: event.firstName, lastName: event.lastName, phoneNumber: event.phoneNumber
    );
    result.fold(
          (failure) {
        print(failure.toString());
        emit(ErrorSignupState(message: NetworkExceptions.getErrorMessage(failure)));
      },
          (user) {
        emit(SuccessSignupState());
      },
    );
  }

/*  FutureOr<void> _changePasswordFunction(
      ChangePasswordEvent event, Emitter<AuthState> emit) async {
    emit(LoadingChangePasswordState());
    final result = await authUseCase.changePassword(
        event.oldPassword, event.newPassword, event.confirmPassword);
    result.fold(
      (failure) {
        emit(ErrorChangePasswordState(message: failure.toString()));
        if (failure is ServerFailure) {
          emit(ErrorChangePasswordState(message: failure.message.toString()));
        } else if (failure is AccountAlreadyTakenFailure) {
          emit(ErrorChangePasswordState(
              message: ErrorMessage.accountAlreadyTaken));
        } else if (failure is OfflineFailure) {
          emit(ErrorChangePasswordState(message: ErrorMessage.offline));
        } else {
          emit(ErrorChangePasswordState(message: ErrorMessage.server));
        }
      },
      (right) {
        emit(SuccessChangePasswordState());
      },
    );
  }


  FutureOr<void> _editAccountFunction(
      EditAccountEvent event, Emitter<AuthState> emit) async {
    emit(LoadingEditAccountState());
    final result =
        await authUseCase.editAccount(event.name, event.email, event.mobile);
    result.fold(
      (failure) {
        emit(ErrorEditAccountState(message: failure.toString()));
        if (failure is ServerFailure) {
          emit(ErrorEditAccountState(message: failure.message.toString()));
        } else if (failure is OfflineFailure) {
          emit(ErrorEditAccountState(message: ErrorMessage.offline));
        } else {
          emit(ErrorEditAccountState(message: ErrorMessage.server));
        }
      },
      (right) {
        emit(SuccessEditAccountState());
      },
    );
  }

  FutureOr<void> _forgotPasswordFunction(
      ForgotPasswordEvent event, Emitter<AuthState> emit) async {
    emit(LoadingForgotPasswordState());
    final result = await authUseCase.forgotPssword(event.email);
    result.fold(
      (failure) {
        emit(ErrorForgotPasswordState(message: failure.toString()));
        if (failure is ServerFailure) {
          emit(ErrorForgotPasswordState(message: failure.message.toString()));
        } else if (failure is OfflineFailure) {
          emit(ErrorForgotPasswordState(message: ErrorMessage.offline));
        } else {
          emit(ErrorForgotPasswordState(message: ErrorMessage.server));
        }
      },
      (right) {
        emit(SuccessForgotPasswordState());
      },
    );
  }

  FutureOr<void> _verifyCodeFunction(
      VerifyCodeEvent event, Emitter<AuthState> emit) async {
    emit(LoadingVerifyCodeState());
    final result = await authUseCase.verifyCode(event.code);
    result.fold(
      (failure) {
        emit(ErrorVerifyCodeState(message: failure.toString()));
        if (failure is ServerFailure) {
          emit(ErrorVerifyCodeState(message: failure.message.toString()));
        } else if (failure is OfflineFailure) {
          emit(ErrorVerifyCodeState(message: ErrorMessage.offline));
        } else {
          emit(ErrorVerifyCodeState(message: ErrorMessage.server));
        }
      },
      (right) {
        emit(SuccessVerifyCodeState());
      },
    );
  }*/
}
