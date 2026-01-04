import 'package:equatable/equatable.dart';

abstract class PasswordResetEvent extends Equatable{
  const PasswordResetEvent();

  @override
  List<Object> get props => [];
}

class ForgotPasswordRequested extends PasswordResetEvent{
  final String email;

  const ForgotPasswordRequested(this.email);

}

class ResetPasswordRequested extends PasswordResetEvent{
  final String email;
  final String otp;
  final String password;

  const ResetPasswordRequested(this.email, this.otp ,this.password);

}

class ResendOtpRequested extends PasswordResetEvent {
  final String email;
  const ResendOtpRequested(this.email);

}