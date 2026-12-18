import 'package:exam_app/config/di/di.dart';
import 'package:exam_app/config/go_router/app_routes.dart';
import 'package:exam_app/config/go_router/route_configuration.dart';
import 'package:exam_app/core/constants/app_strings.dart';
import 'package:exam_app/core/theme/app_colors.dart';
import 'package:exam_app/features/auth/domain/request_params_class/sign_in_request.dart';
import 'package:exam_app/features/auth/presentation/cubit/auth_event.dart';
import 'package:exam_app/features/auth/presentation/cubit/auth_state.dart';
import 'package:exam_app/features/auth/presentation/cubit/auth_view_model.dart';
import 'package:exam_app/features/auth/presentation/views/sign_up_view.dart';
import 'package:exam_app/features/auth/presentation/widgets/auth_footer.dart';
import 'package:exam_app/features/auth/presentation/widgets/custom_auth_button.dart';
import 'package:exam_app/features/auth/presentation/widgets/custom_text_field.dart';
import 'package:exam_app/features/auth/presentation/widgets/validators.dart';
import 'package:exam_app/features/home/presentation/views/home_view.dart';
import 'dart:developer';

import 'package:exam_app/config/di/di.dart';
import 'package:exam_app/config/go_router/route_configuration.dart';
import 'package:exam_app/core/constants/app_strings.dart';
import 'package:exam_app/core/theme/app_colors.dart';
import 'package:exam_app/features/auth/domain/request_params_class/sign_in_request.dart';
import 'package:exam_app/features/auth/presentation/cubit/auth_event.dart';
import 'package:exam_app/features/auth/presentation/cubit/auth_state.dart';
import 'package:exam_app/features/auth/presentation/cubit/auth_view_model.dart';
import 'package:exam_app/features/auth/presentation/views/forget_password_view.dart';
import 'package:exam_app/features/auth/presentation/views/sign_up_view.dart';
import 'package:exam_app/features/auth/presentation/widgets/auth_footer.dart';
import 'package:exam_app/features/auth/presentation/widgets/custom_auth_button.dart';
import 'package:exam_app/features/auth/presentation/widgets/custom_text_field.dart';
import 'package:exam_app/features/auth/presentation/widgets/validators.dart';
import 'package:exam_app/features/home/presentation/views/home_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SignInView extends StatelessWidget {

  const SignInView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AuthViewModel>(
      create: (context) => getIt<AuthViewModel>(),
      // Separate widget: its context sits below the provider, and the
      // controllers live in its State (not recreated on rebuild).
      child: const _SignInBody(),
    );
  }
}

class _SignInBody extends StatefulWidget {
  const _SignInBody();

  @override
  State<_SignInBody> createState() => _SignInBodyState();
}

class _SignInBodyState extends State<_SignInBody> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _rememberMe = ValueNotifier<bool>(false);

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _rememberMe.dispose();
    super.dispose();
  }

  String? _passwordValidator(String? v) =>
      (v == null || v.isEmpty) ? AppStrings.passwordIsRequired : null;

  /// Drives the grey / blue button (no error text shown by this check).
  bool get _isFormValid =>
      Validators.email(_email.text) == null && _password.text.isNotEmpty;

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final request = SignInRequest(
      email: _email.text.trim(),
      password: _password.text,
    );
    context
        .read<AuthViewModel>()
        .doEvent(SignInEvent(request, rememberMe: _rememberMe.value));
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthViewModel, AuthState>(
      listenWhen: (previous, current) =>
      previous.authState != current.authState,
      listener: (context, state) {
        final s = state.authState;

        if (s.isLoading) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              const SnackBar(content: Text(AppStrings.loggingInTheBackground)),
            );
        } else if (s.errMsg != null) {
          // Wrong credentials / network problem: stay and let them retry.
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(SnackBar(
              content: Text(
                '${s.errMsg}\n ${AppStrings.pleaseCheckYourData}',
              ),
            ));
        } else if (s.data != null) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              const SnackBar(content: Text(AppStrings.loggedInSuccessfully)),
            );
          // Token already saved by the view model -> safe to go Home.
          context.go(HomeView.routePath);
        }
      },
      buildWhen: (previous, current) =>
      previous.authState.isLoading != current.authState.isLoading,
      builder: (context, state) {
        const gap = SizedBox(height: 16);

        return Scaffold(
          appBar: AppBar(
            titleSpacing: 0,
            centerTitle: false,
            leading: IconButton(
              icon: const Icon(Icons.chevron_left),
              onPressed: () {
                if (context.canPop()) context.pop();
              },
            ),
            title: const Text(AppStrings.loginButton, style: TextStyle(fontSize: 16)),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              child: Form(
                key: _formKey,
                // Errors show only after the user touches a field.
                autovalidateMode: AutovalidateMode.onUserInteraction,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    CustomTextField(
                      controller: _email,
                      label: AppStrings.emailLabel,
                      hint: AppStrings.emailHint,
                      keyboardType: TextInputType.emailAddress,
                      validator: Validators.email, // "This Email is not valid"
                    ),
                    gap,
                    CustomTextField(
                      controller: _password,
                      label: AppStrings.passwordLabel,
                      hint: AppStrings.passwordHint, // was passwordLabel
                      isPassword: true,
                      textInputAction: TextInputAction.done,
                      validator: _passwordValidator,
                    ),
                    const SizedBox(height: 8),

                    // [ ] Remember me                    Forget password?
                    Row(
                      children: [
                        ValueListenableBuilder<bool>(
                          valueListenable: _rememberMe,
                          builder: (context, value, _) => SizedBox(
                            width: 24,
                            height: 24,
                            child: Checkbox(
                              value: value,
                              visualDensity: VisualDensity.compact,
                              materialTapTargetSize:
                              MaterialTapTargetSize.shrinkWrap,
                              activeColor: AppColors.primaryColor,
                              onChanged: (v) =>
                              _rememberMe.value = v ?? false,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text(AppStrings.rememberMe,
                            style: TextStyle(fontSize: 12)),
                        const Spacer(),
                        GestureDetector(
                          onTap: () {
                            // TODO: context.push(ForgetPasswordView.routePath);
                            context.push(AppRoutes.forgetPassword);
                          },
                          child: const Text(
                            AppStrings.forgetPassword,
                            style: TextStyle(
                              fontSize: 12,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 40),

class _SignInBody extends StatefulWidget {
  const _SignInBody();

  @override
  State<_SignInBody> createState() => _SignInBodyState();
}

class _SignInBodyState extends State<_SignInBody> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _rememberMe = ValueNotifier<bool>(false);

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    _rememberMe.dispose();
    super.dispose();
  }

  String? _passwordValidator(String? v) =>
      (v == null || v.isEmpty) ? AppStrings.passwordIsRequired : null;

  /// Drives the grey / blue button (no error text shown by this check).
  bool get _isFormValid =>
      Validators.email(_email.text) == null && _password.text.isNotEmpty;

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final request = SignInRequest(
      email: _email.text.trim(),
      password: _password.text,
    );
    context
        .read<AuthViewModel>()
        .doEvent(SignInEvent(request, rememberMe: _rememberMe.value));
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthViewModel, AuthState>(
      listenWhen: (previous, current) =>
      previous.authState != current.authState,
      listener: (context, state) {
        final s = state.authState;
        if (s.data != null) {
          // Token already saved by the view model -> safe to go Home.
          context.go(HomeView.routePath);
        }
      },
      buildWhen: (previous, current) =>
      previous.authState.isLoading != current.authState.isLoading,
      builder: (context, state) {
        const gap = SizedBox(height: 16);

        return Scaffold(
          appBar: AppBar(
            titleSpacing: 0,
            centerTitle: false,
            leading: IconButton(
              icon: const Icon(Icons.chevron_left),
              onPressed: () {
                if (context.canPop()) context.pop();
              },
            ),
            title: const Text(AppStrings.loginButton, style: TextStyle(fontSize: 16)),
          ),
          body: SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              child: Form(
                key: _formKey,
                // Errors show only after the user touches a field.
                autovalidateMode: AutovalidateMode.onUserInteraction,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    CustomTextField(
                      controller: _email,
                      label: AppStrings.emailLabel,
                      hint: AppStrings.emailHint,
                      keyboardType: TextInputType.emailAddress,
                      validator: Validators.email, // "This Email is not valid"
                    ),
                    gap,
                    CustomTextField(
                      controller: _password,
                      label: AppStrings.passwordLabel,
                      hint: AppStrings.passwordHint, // was passwordLabel
                      isPassword: true,
                      textInputAction: TextInputAction.done,
                      validator: _passwordValidator,
                    ),
                    const SizedBox(height: 8),

                    // [ ] Remember me                    Forget password?
                    Row(
                      children: [
                        ValueListenableBuilder<bool>(
                          valueListenable: _rememberMe,
                          builder: (context, value, _) => SizedBox(
                            width: 24,
                            height: 24,
                            child: Checkbox(
                              value: value,
                              visualDensity: VisualDensity.compact,
                              materialTapTargetSize:
                              MaterialTapTargetSize.shrinkWrap,
                              activeColor: AppColors.primaryColor,
                              onChanged: (v) =>
                              _rememberMe.value = v ?? false,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text(AppStrings.rememberMe,
                            style: TextStyle(fontSize: 12)),
                        const Spacer(),
                        GestureDetector(
                          onTap: () {
                            // TODO: context.push(ForgetPasswordView.routePath);
                          },
                          child: const Text(
                            AppStrings.forgetPassword,
                            style: TextStyle(
                              fontSize: 12,
                              decoration: TextDecoration.underline,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 40),

                    // Rebuilds on each keystroke (blue when valid) and on
                    // loading changes (spinner while the request runs).
                    ListenableBuilder(
                      listenable: Listenable.merge([_email, _password]),
                      builder: (context, _) => CustomAuthButton(
                        title: AppStrings.loginButton,
                        isLoading: state.authState.isLoading,
                        onPressed: _isFormValid ? _submit : null,
                      ),
                    ),
                    const SizedBox(height: 12),
                    AuthFooter(
                      message: AppStrings.doNotHaveAccount,
                      actionText: AppStrings.createAccount,
                      onPressed: () => context.push(AppRoutes.signUp),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
                    // Rebuilds on each keystroke (blue when valid) and on
                    // loading changes (spinner while the request runs).
                    ListenableBuilder(
                      listenable: Listenable.merge([_email, _password]),
                      builder: (context, _) => CustomAuthButton(
                        title: AppStrings.loginButton,
                        isLoading: state.authState.isLoading,
                        onPressed: _isFormValid ? _submit : null,
                      ),
                    ),
                    const SizedBox(height: 12),
                    AuthFooter(
                      message: AppStrings.doNotHaveAccount,
                      actionText: AppStrings.doNotHaveAccount,
                      onPressed: () => context.push(AppRoutes.signUp),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}