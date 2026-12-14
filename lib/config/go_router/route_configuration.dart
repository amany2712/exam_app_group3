import 'package:exam_app/config/di/di.dart';
import 'package:exam_app/core/storage/token_storage.dart';
import 'package:exam_app/features/auth/presentation/cubit/auth_view_model.dart';
import 'package:exam_app/features/auth/presentation/views/email_verification_view.dart';
import 'package:exam_app/features/auth/presentation/views/forget_password_view.dart';
import 'package:exam_app/features/auth/presentation/views/reset_password_view.dart';
import 'package:exam_app/features/auth/presentation/views/sign_in_view.dart';
import 'package:exam_app/features/auth/presentation/views/sign_up_view.dart';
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
}

final GoRouter goRouter = GoRouter(
  initialLocation: AppRoutes.signIn,

  // Runs on startup and on every navigation:
  //  - has a token  + on an auth page  -> go Home (remembered user skips login)
  //  - no token     + on a private page -> go to Login (also covers logout)
  redirect: (context, state) {
    final hasToken = getIt<TokenStorage>().token != null;
    final loc = state.matchedLocation;
    final onAuthPage = loc == AppRoutes.signIn ||
    loc == AppRoutes.signUp ||
    loc == AppRoutes.forgetPassword ||
    loc == AppRoutes.verifyResetCode ||
    loc == AppRoutes.resetPassword;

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
      builder: (context, state) => const HomeView(),
    ),
     GoRoute(
     path: AppRoutes.forgetPassword,
     builder: (context, state) {
     return BlocProvider(
      create: (_) => getIt<AuthViewModel>(),
      child: const ForgetPasswordView(),
     );
      },
    ),
    GoRoute(
      path: AppRoutes.verifyResetCode,
      builder: (context, state) {
        final email = state.extra as String;

        return BlocProvider(
          create: (_) => getIt<AuthViewModel>(),
          child: EmailVerificationView(email: email),
        );
      },
    ),

    GoRoute(
      path: AppRoutes.resetPassword,
      builder: (context, state) {
        final email = state.extra as String;

        return BlocProvider(
          create: (_) => getIt<AuthViewModel>(),
          child: ResetPasswordView(email: email),
        );
      },
    ),
  ],
);