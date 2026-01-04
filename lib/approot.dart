import 'package:codereview/view/Home/ui/homeview.dart';
import 'package:codereview/view/auth/bloc/auth_bloc.dart';
import 'package:codereview/view/auth/bloc/auth_state.dart';
import 'package:codereview/view/auth/ui/auth_screen.dart';
import 'package:codereview/view/splashscreen/splashscreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppRoot extends StatelessWidget {
  const AppRoot({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc , AuthState>(builder: (context , state){
      // Splash
      if (state is AuthInitial || state is AuthLoading) {
        return const SplashScreen();
      }

      // Logged in
      if (state is AuthAuthenticated) {
        return const HomeScreen();
      }

      // Login / Signup
      if (state is AuthUiState) {
        return const AuthScreen();
      }

      // Fallback
      return const SplashScreen();
    },);
  }
}
