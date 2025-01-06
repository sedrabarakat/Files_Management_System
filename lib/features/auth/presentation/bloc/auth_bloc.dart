import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_apps/core/data/data_sources/local.dart';
import '../../../../core/domain/error_handler/network_exceptions.dart';
import '../../domain/usecases/authusecases.dart';
import 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {


  AuthUseCase authUseCase;

  AuthBloc(this.authUseCase) : super(AuthInitial()) {
    on<LoginEvent>(loginFunction);
    on<SignupEvent>(signUpFunction);
    on<LogoutEvent>(logoutFunction);
    on<SetFcmEvent>(setFcm);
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
       // add(SetFcmEvent());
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

  Future<void> logoutFunction(
      LogoutEvent event, Emitter<AuthState> emit) async {
    emit(LoadingLogoutState());
    final result = await authUseCase.logout();
    result.fold(
          (failure) {
        emit(ErrorLogoutState(message: NetworkExceptions.getErrorMessage(failure)));
      },
          (base) {
        emit(SuccessLogoutState());
      },
    );
  }

  Future<void>setFcm(SetFcmEvent event, Emitter<AuthState> emit)async{
    emit(LoadingSetFcmState());
    final result = await authUseCase.setFcm(
        fcmToken: HiveService.authBox!.get("FcmToken")
    );
    result.fold((error){
      emit(ErrorSetFcmState(message: NetworkExceptions.getErrorMessage(error)));
    }, (success){
      emit(SuccessSetFcmState());
    });
  }

}
