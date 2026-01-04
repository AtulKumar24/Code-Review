import 'package:codereview/domain/usecases/getprofile_usecase.dart';
import 'package:codereview/domain/usecases/isloggedin_usecase.dart';
import 'package:codereview/domain/usecases/loginusecase.dart';
import 'package:codereview/domain/usecases/logout_usecase.dart';
import 'package:codereview/domain/usecases/signin_usecase.dart';
import 'package:codereview/view/auth/bloc/auth_event.dart';
import 'package:codereview/view/auth/bloc/auth_state.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase loginUseCase;
  final SignupUseCase signupUseCase;
  final GetProfileUseCase getProfileUseCase;
  final IsLoggedInUseCase isLoggedInUseCase;
  final LogoutUseCase logoutUseCase;


  AuthBloc(this.loginUseCase , this.getProfileUseCase , this.signupUseCase, this.isLoggedInUseCase, this.logoutUseCase) : super(AuthInitial()) {
    on<AppStarts>((event, emit) async {
      debugPrint("🔵 APP STARTS EVENT TRIGGERED");
      emit(AuthLoading());
      final isLoggedIn = await isLoggedInUseCase.call();
      debugPrint("🔵 IS LOGGED IN: $isLoggedIn");
      if (isLoggedIn) {
        try {
          debugPrint("🔵 ATTEMPTING TO GET PROFILE");
          final user = await getProfileUseCase.call();
          debugPrint("🔵 PROFILE RETRIEVED SUCCESSFULLY: ${user.name}");
          emit(AuthAuthenticated(user));
        } catch (e) {
          debugPrint("🔴 GET PROFILE FAILED: $e");
          emit(AuthUiState(mode: AuthScreenMode.login));
        }
      } else {
        debugPrint("🔴 NOT LOGGED IN - SHOWING LOGIN SCREEN");
        emit(const AuthUiState(mode: AuthScreenMode.login));
      }
    });

    on<ToggleAuthMode>((event, emit) async {
      if (state is AuthUiState) {
        final current = state as AuthUiState;
        emit(
          AuthUiState(
            mode: current.mode == AuthScreenMode.login
                ? AuthScreenMode.signup
                : AuthScreenMode.login,
          ),
        );
      }
    });

    on<SubmitLogin>((event, emit) async {
      debugPrint("SUBMIT LOGIN EVENT RECEIVED");
      emit(AuthUiState(mode: AuthScreenMode.login, isLoading: true));
      try {
        debugPrint("CALLING AUTH SERVICE LOGIN");
        final user = await loginUseCase.call(
          event.email,
          event.password,
        );
        debugPrint("LOGIN SUCCESS");
        emit(AuthAuthenticated(user));
      } catch (e) {
        debugPrint("LOGIN ERROR: $e");
        emit(
          AuthUiState(
            mode: AuthScreenMode.login,
            isLoading: false,
            errorMessage: e.toString(),
          ),
        );
      }
    });

    on<SubmitSignup>((event, emit) async {
      debugPrint("SUBMIT SIGNUP EVENT RECEIVED");
      emit(AuthUiState(mode: AuthScreenMode.signup, isLoading: true));
      try {
        debugPrint("CALLING AUTH SERVICE SIGNUP");
        final user = await signupUseCase.call(
          name: event.name,
          email: event.email,
          pass: event.password,
          photo: event.photo,
        );
        debugPrint("SIGNUP SUCCESS");
        emit(const AuthUiState(mode: AuthScreenMode.login));
      } catch (e) {
        debugPrint("SIGNUP ERROR: $e");
        emit(
          AuthUiState(
            mode: AuthScreenMode.signup,
            isLoading: false,
            errorMessage: e.toString(),
          ),
        );
      }
    });

    on<ToggleObscure>((event,emit){
      if(state is AuthUiState){
        final currentState = state as AuthUiState;
        emit(currentState.copyWith(isObscure: !currentState.isObscure));
      }
    });

    on<LogoutRequested>((event, emit) async {
      emit(AuthLoading());
      try{
        await logoutUseCase.call();
        emit(AuthUiState(mode: AuthScreenMode.login));
      }catch(e){
        emit(AuthError(e.toString()));
        rethrow;
      }
    });

  }
}
