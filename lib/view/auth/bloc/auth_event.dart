import 'dart:io';

import 'package:equatable/equatable.dart';

abstract class AuthEvent extends Equatable{
  const AuthEvent();

  @override
  List<Object?> get props => [];

}
/// APP STARTS

class AppStarts extends AuthEvent{}

// User taps logout
class LogoutRequested extends AuthEvent{}


class ToggleAuthMode extends AuthEvent {}

class SubmitLogin extends AuthEvent {
  final String email;
  final String password;
  const SubmitLogin(this.email, this.password);
}

class SubmitSignup extends AuthEvent {
  final String name;
  final String email;
  final String password;
  final File? photo;

  const SubmitSignup(
      this.name,
      this.email,
      this.password,
      this.photo,
      );
}

class ToggleObscure extends AuthEvent {}



