import 'package:codereview/core/services/authsevice.dart';
import 'package:codereview/core/state/app_state.dart';
import 'package:codereview/core/state/appbloc.dart';
import 'package:codereview/view/passwordreset/bloc/passwordresetevent.dart';
import 'package:codereview/view/passwordreset/bloc/passwordresetstate.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PasswordResetBloc extends Bloc<PasswordResetEvent, PasswordResetState> {
  final AuthService authService;
  final AppBloc appBloc;

  PasswordResetBloc(this.authService, this.appBloc) : super(PasswordResetInitial()) {
    on<ForgotPasswordRequested>((event, emit) async{
      debugPrint("Bloc received request for email: ${event.email}");
      // appBloc.showLoader();
      emit(PasswordResetLoading());
      try{
        await authService.forgotPassword(event.email);
        debugPrint("AuthService call result");
        emit(ForgotPasswordOtpSent());
      }catch(e){
        emit(PasswordResetError(e.toString()));
      }
    });

    on<ResetPasswordRequested>((event, emit) async {
      emit(PasswordResetLoading());
      try {
        await authService.resetPassword(
          email: event.email,
          otp: event.otp,
          password: event.password,
        );
        emit(PasswordResetSuccess());
      } catch (e) {
        emit(PasswordResetError(e.toString()));
      }
    });

    on<ResendOtpRequested>((event, emit) async {
      emit(PasswordResetLoading());
      try {
        await authService.forgotPassword(event.email);
        emit(ForgotPasswordOtpSent());
      } catch (e) {
        emit(PasswordResetError(e.toString()));
      }
    });
  }
}