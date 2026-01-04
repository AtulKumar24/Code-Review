import 'package:codereview/data/models/userprofile.dart';
import 'package:codereview/domain/entities/userentity.dart';
import 'package:equatable/equatable.dart';

abstract class AuthState extends Equatable{
  const AuthState();

  @override
  List<Object?> get props => [];

}

class AuthInitial extends AuthState{}

class AuthLoading extends AuthState{}

class AuthAuthenticated extends AuthState{
  final UserEntity userProfile;

  const AuthAuthenticated(this.userProfile);

  @override
  List<Object?> get props => [userProfile];
}

class AuthError extends AuthState {
  final String message;

  const AuthError(this.message);

  @override
  List<Object?> get props => [message];
}

enum AuthScreenMode { login, signup }

class AuthUiState extends AuthState {
  final AuthScreenMode mode;
  final bool isLoading;
  final String? errorMessage;
  final bool isObscure;

  const AuthUiState({
    required this.mode,
    this.isLoading = false,
    this.errorMessage,
    this.isObscure = true,
  });

  @override
  List<Object?> get props => [mode, isLoading, errorMessage,isObscure];

  AuthUiState copyWith({
    AuthScreenMode? mode,
    bool? isLoading,
    bool? isObscure,
    String? errorMessage,
  }) {
    return AuthUiState(
      mode: mode ?? this.mode,
      isLoading: isLoading ?? this.isLoading,
      isObscure: isObscure ?? this.isObscure,
      errorMessage: errorMessage,
    );
  }
}


