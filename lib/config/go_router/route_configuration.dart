import 'package:exam_app/config/di/di.dart';
import 'package:exam_app/config/go_router/app_routes.dart';
import 'package:exam_app/core/storage/token_storage.dart';
import 'package:exam_app/features/auth/presentation/views/sign_in_view.dart';
import 'package:exam_app/features/auth/presentation/views/sign_up_view.dart';
import 'package:exam_app/features/home/presentation/views/home_view.dart';
import 'package:go_router/go_router.dart';



final GoRouter goRouter = GoRouter(
  initialLocation: AppRoutes.signIn,

  // Runs on startup and on every navigation:
  //  - has a token  + on an auth page  -> go Home (remembered user skips login)
  //  - no token     + on a private page -> go to Login (also covers logout)
  redirect: (context, state) {
    final hasToken = getIt<TokenStorage>().getToken() != null;
    final loc = state.matchedLocation;
    final onAuthPage = loc == AppRoutes.signIn || loc == AppRoutes.signUp;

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
  ],
);