import 'package:equatable/equatable.dart';

abstract class PasswordResetState extends Equatable{
  const PasswordResetState();

  @override
  List<Object> get props => [];
}

class PasswordResetInitial extends PasswordResetState{}

class PasswordResetLoading extends PasswordResetState{}

class ForgotPasswordOtpSent extends PasswordResetState{}

class PasswordResetSuccess extends PasswordResetState{}

class PasswordResetError extends PasswordResetState {
  final String message;
  const PasswordResetError(this.message);

  @override
  List<Object> get props => [message];
}