import 'package:codereview/core/services/authsevice.dart';
import 'package:codereview/core/services/storage/usercache.dart';
import 'package:codereview/core/state/appbloc.dart';
import 'package:codereview/data/repositories/auth_repositories.dart';
import 'package:codereview/data/repositories/authrepositoryimp.dart';
import 'package:codereview/domain/usecases/getprofile_usecase.dart';
import 'package:codereview/domain/usecases/imagecodereview_usecase.dart';
import 'package:codereview/domain/usecases/isloggedin_usecase.dart';
import 'package:codereview/domain/usecases/loginusecase.dart';
import 'package:codereview/domain/usecases/logout_usecase.dart';
import 'package:codereview/domain/usecases/signin_usecase.dart';
import 'package:codereview/view/Home/bloc/code_bloc.dart';
import 'package:codereview/view/auth/bloc/auth_bloc.dart';
import 'package:codereview/view/auth/bloc/auth_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_native_splash/flutter_native_splash.dart';
import 'app.dart';
import 'core/network/apiclient.dart';
import 'core/services/code_review_services.dart';
import 'data/repositories/code_review_imp.dart';
import 'domain/usecases/getcodereview_usecase.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // FlutterNativeSplash.preserve(widgetsBinding: widgetsBinding);

  // Initialize UserCache before using it
  await UserCache.init();

  AuthService authService = AuthService();
  final userCache = UserCache();
  final authRepository = AuthRepositoryImp(authService, userCache);

  runApp(
      MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (_) => AuthBloc(
              LoginUseCase(authRepository),
              GetProfileUseCase(authRepository),
              SignupUseCase(authRepository),
              IsLoggedInUseCase(authRepository),
              LogoutUseCase(authRepository),
            )..add(AppStarts()),
          ),
          BlocProvider(
            create: (_) => CodeBloc(
                CodeReviewUseCase(
                    CodeReviewRepositoryImp(
                        CodeReviewServices(
                            ApiClient()))),
                ImageCodeReviewUseCase(
                    CodeReviewRepositoryImp(
                        CodeReviewServices(
                            ApiClient())))
            ),
          ),
        ],
        child: const MyApp(),
  )
  );
}

