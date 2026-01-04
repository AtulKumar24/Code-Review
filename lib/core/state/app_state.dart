
abstract class AppState {}

class AppIdle extends AppState {}

class AppLoading extends AppState {}

class AppError extends AppState {
  final String message;
  AppError(this.message);
}