import 'package:exam_app/config/di/di.dart';
import 'package:exam_app/core/storage/token_storage.dart';
import 'package:exam_app/features/auth/presentation/views/email_verification_view.dart';
import 'package:exam_app/features/auth/presentation/views/forget_password_view.dart';
import 'package:exam_app/features/auth/presentation/views/reset_password_view.dart';
import 'package:exam_app/features/auth/presentation/views/sign_in_view.dart';
import 'package:exam_app/features/auth/presentation/views/sign_up_view.dart';
import 'package:exam_app/features/home/profile/presentation/views/profile_view.dart';
import 'package:exam_app/features/home/result/presentation/views/result_view.dart';
import 'package:exam_app/features/home/subjects/presentation/cubit/subjects_view_model.dart';
import 'package:exam_app/features/home/subjects/presentation/views/home_view.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class AppRoutes {
  static const signIn = '/sign-in';
  static const signUp = '/sign-up';
  static const forgetPassword = '/forget_password';
  static const verifyResetCode = '/verify-reset-code';
  static const resetPassword = '/reset-password';
  static const home = '/home';
  static const result = '/result';
  static const profile = '/profile';
}

final GoRouter goRouter = GoRouter(
  initialLocation: AppRoutes.signIn,

  // Runs on startup and on every navigation:
  //  - has a token  + on an auth page  -> go Home (remembered user skips login)
  //  - no token     + on a private page -> go to Login (also covers logout)
  redirect: (context, state) {
    final hasToken = getIt<TokenStorage>().token != null;
    final loc = state.matchedLocation;
    final onAuthPage =
        loc == AppRoutes.signIn ||
        loc == AppRoutes.signUp ||
        loc == AppRoutes.forgetPassword ||
        loc == AppRoutes.verifyResetCode ||
        loc == AppRoutes.resetPassword ||
        loc == AppRoutes.result ||
        loc == AppRoutes.profile;

    if (hasToken && onAuthPage) return AppRoutes.home;
    if (!hasToken && !onAuthPage) return AppRoutes.signIn;
    return null; // stay where you are
  },

  routes: [
    GoRoute(
      path: AppRoutes.signIn,
      builder: (context, state) => const SignInView(),
    ),
    GoRoute(
      path: AppRoutes.signUp,
      builder: (context, state) => const SignUpView(),
    ),
    GoRoute(
  path: AppRoutes.home,
  builder: (context, state) => BlocProvider(
    create: (context) => getIt<SubjectsViewModel>(),
    child: const HomeView(),
  ),
),
    GoRoute(
      path: AppRoutes.forgetPassword,
      builder: (context, state) => const ForgetPasswordView(),
    ),
    GoRoute(
      path: AppRoutes.verifyResetCode,
      builder: (context, state) {
        final email = state.extra as String;
        return EmailVerificationView(email: email);
      },
    ),

    GoRoute(
      path: AppRoutes.resetPassword,
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>;

        return ResetPasswordView(
          email: extra['email'],
          authViewModel: extra['authViewModel'],
        );
      },
    ),
    GoRoute(
      path: AppRoutes.result,
      builder: (context, state) => const ResultView(),
    ),

    GoRoute(
      path: AppRoutes.profile,
      builder: (context, state) => const ProfileView(),
    )
  ],
);
