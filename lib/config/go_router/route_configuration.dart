import 'package:exam_app/config/di/di.dart';
import 'package:exam_app/config/go_router/app_routes.dart';
import 'package:exam_app/core/constants/app_strings.dart';
import 'package:exam_app/core/storage/token_storage.dart';
import 'package:exam_app/features/auth/presentation/views/email_verification_view.dart';
import 'package:exam_app/features/auth/presentation/views/forget_password_view.dart';
import 'package:exam_app/features/auth/presentation/views/reset_password_view.dart';
import 'package:exam_app/features/auth/presentation/views/sign_in_view.dart';
import 'package:exam_app/features/auth/presentation/views/sign_up_view.dart';
import 'package:exam_app/features/exams/presentation/views/exam_score.dart';
import 'package:exam_app/features/exams/presentation/views/exam_view.dart';
import 'package:exam_app/features/home/profile/presentation/views/profile_view.dart';
import 'package:exam_app/features/home/subjects/presentation/views/exam_details_view.dart';
import 'package:exam_app/features/home/subjects/presentation/views/exams_view.dart';
import 'package:exam_app/features/home/subjects/presentation/views/navigation_bar_view.dart';
import 'package:exam_app/features/result/presentation/views/result_view.dart';
import 'package:go_router/go_router.dart';

final GoRouter goRouter = GoRouter(
  initialLocation: AppRoutes.signIn,

  // Runs on startup and on every navigation:
  //  - has a token  + on an auth page  -> go Home (remembered user skips login)
  //  - no token     + on a private page -> go to Login (also covers logout)
  redirect: (context, state) async {
    final token = await getIt<TokenStorage>().getToken();
    final hasToken = token != null && token.isNotEmpty;
    final loc = state.matchedLocation;
    final onAuthPage =
        loc == AppRoutes.signIn ||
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
      builder: (context, state) => const NavigationBarView(),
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
    ),

    GoRoute(
      path: AppRoutes.exams,
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>;

        return ExamsView(
          subjectId: extra[AppStrings.subjectId],
          subjectName: extra[AppStrings.subjectName],
          subjectImage: extra[AppStrings.subjectImage],
        );
      },
    ),
    GoRoute(
      path: AppRoutes.examDetails,
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>;
        return ExamDetailsView(
          duration: extra[AppStrings.duration],
          numberOfQuestions: extra[AppStrings.numberOfQuestions],
          subjectName: extra[AppStrings.subjectName],
          title: extra[AppStrings.title],
          id: extra[AppStrings.id],
          subjectImage: extra[AppStrings.subjectImage],
        );
      },
    ),
    //exam view
    GoRoute(
      path: AppRoutes.examView,
      builder: (context, state) {
        final examId = state.extra as String;
        return ExamView(examId: examId);
      },
    ),
    //score exam
    GoRoute(
      path: AppRoutes.scoreView,
      name: AppRoutes.scoreView,
      builder: (context, state) {
        final extra = state.extra as Map<String, dynamic>;    

        return ExamScore(
          correct: extra[AppStrings.correct] as int,    
          wrong: extra[AppStrings.wrong] as int,    
          total: extra[AppStrings.total] as String,    
        );
      },
    ),
  ],
);
