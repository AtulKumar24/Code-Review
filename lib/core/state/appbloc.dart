

import 'package:codereview/core/state/app_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppBloc extends Cubit<AppState> {
  AppBloc() : super(AppIdle());

  void showLoader() => emit(AppLoading());

  void hideLoader() => emit(AppIdle());

  void showError(String message) => emit(AppError(message));
}