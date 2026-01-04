import 'package:codereview/approot.dart';
import 'package:codereview/core/network/apiclient.dart';
import 'package:codereview/core/services/authsevice.dart';
import 'package:codereview/core/services/code_review_services.dart';
import 'package:codereview/core/services/storage/usercache.dart';
import 'package:codereview/core/state/appbloc.dart';
import 'package:codereview/data/repositories/code_review_imp.dart';
import 'package:codereview/domain/entities/code_review_result_entity.dart';
import 'package:codereview/domain/usecases/getcodereview_usecase.dart';
import 'package:codereview/domain/usecases/imagecodereview_usecase.dart';
import 'package:codereview/view/Home/bloc/code_bloc.dart';
import 'package:codereview/view/Home/ui/homeview.dart';
import 'package:codereview/view/Home/ui/resultscreen.dart';
import 'package:codereview/view/auth/ui/auth_screen.dart';
import 'package:codereview/view/passwordreset/bloc/passwordresetbloc.dart';
import 'package:codereview/view/passwordreset/ui/forgot_pass.dart';
import 'package:codereview/view/passwordreset/ui/reset_pass.dart';
import 'package:codereview/view/profile/ui/profile.dart';
import 'package:codereview/view/splashscreen/splashscreen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const AppRoot(),
      ),
      GoRoute(
          path: '/home',
          builder: (context, state) {
            return BlocProvider(
              create: (_) => CodeBloc(CodeReviewUseCase(CodeReviewRepositoryImp(CodeReviewServices(ApiClient()))) , ImageCodeReviewUseCase(CodeReviewRepositoryImp(CodeReviewServices(ApiClient())))),
              child: const HomeScreen(),
            );
          }
      ),
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
          path: '/auth',
          builder: (context, state) => const AuthScreen()
      ),
      GoRoute(
          path: '/foPa',
          builder: (context, state) {
            return BlocProvider(
              create: (_) => PasswordResetBloc(AuthService(),AppBloc()),
              child: const ForgotPasswordScreen(),
            );
        },
      ),
      GoRoute(
        path: '/rePa',
        builder: (context, state) {
          final email = state.extra as String;

          return BlocProvider(
            create: (_) => PasswordResetBloc(AuthService(),AppBloc()),
            child: ResetPasswordOtpScreen(email: email),
          );
        },
      ),
      GoRoute(
          path: '/result',
          builder: (context, state) {
            final review = state.extra as CodeReviewEntity;
            return BlocProvider(
              create: (_) => CodeBloc(CodeReviewUseCase(CodeReviewRepositoryImp(CodeReviewServices(ApiClient()))) , ImageCodeReviewUseCase(CodeReviewRepositoryImp(CodeReviewServices(ApiClient())))),
              child: ResultScreen(review: review)
            );
          }
      ),
      GoRoute(
          path: '/profile',
          builder: (context, state) {
            return const Profile();
          }
      ),

    ],
  );
}
