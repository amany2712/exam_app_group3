import 'package:exam_app/config/di/di.dart';
import 'package:exam_app/config/go_router/route_configuration.dart';
import 'package:exam_app/core/constants/app_strings.dart';
import 'package:exam_app/features/auth/domain/request_params_class/sign_up_request.dart';
import 'package:exam_app/features/auth/presentation/cubit/auth_event.dart';
import 'package:exam_app/features/auth/presentation/cubit/auth_state.dart';
import 'package:exam_app/features/auth/presentation/cubit/auth_view_model.dart';
import 'package:exam_app/features/auth/presentation/views/sign_in_view.dart';
import 'package:exam_app/features/auth/presentation/widgets/auth_footer.dart';
import 'package:exam_app/features/auth/presentation/widgets/custom_auth_button.dart';
import 'package:exam_app/features/auth/presentation/widgets/custom_text_field.dart';
import 'package:exam_app/features/auth/presentation/widgets/validators.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class SignUpView extends StatelessWidget {
  // static const routePath = "/sign_up";
  // static const routeName = "sign_up";

  const   SignUpView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AuthViewModel>(
      create: (context) => getIt<AuthViewModel>(),
      // Separate widget so its context is *below* the BlocProvider.
      child: const _SignUpBody(),
    );
  }
}

class _SignUpBody extends StatefulWidget {
  const _SignUpBody();

  @override
  State<_SignUpBody> createState() => _SignUpBodyState();
}

class _SignUpBodyState extends State<_SignUpBody> {
  final _formKey = GlobalKey<FormState>();

  final _username = TextEditingController();
  final _firstName = TextEditingController();
  final _lastName = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirmPassword = TextEditingController();
  final _phone = TextEditingController();

  late final List<TextEditingController> _controllers = [
    _username,
    _firstName,
    _lastName,
    _email,
    _password,
    _confirmPassword,
    _phone,
  ];

  @override
  void dispose() {
    for (final c in _controllers) {
      c.dispose();
    }
    super.dispose();
  }

  /// Drives the grey / blue button without showing any error message.
  bool get _isFormValid =>
      Validators.username(_username.text) == null &&
          Validators.name(_firstName.text) == null &&
          Validators.name(_lastName.text) == null &&
          Validators.email(_email.text) == null &&
          Validators.password(_password.text) == null &&
          Validators.confirmPassword(_confirmPassword.text, _password.text) ==
              null &&
          Validators.phone(_phone.text) == null;

  void _submit() {
    if (!(_formKey.currentState?.validate() ?? false)) return;

    final request = SignUpRequest(
      username: _username.text.trim(),
      firstName: _firstName.text.trim(),
      lastName: _lastName.text.trim(),
      email: _email.text.trim(),
      password: _password.text,
      rePassword: _confirmPassword.text,
      phone: _phone.text.trim(),
    );

    context.read<AuthViewModel>().doEvent(SignUpEvent(request));
  }

  @override
  Widget build(BuildContext context) {
    const gap = SizedBox(height: 16);
    const hGap = SizedBox(width: 12);

    return BlocListener<AuthViewModel, AuthState>(
      listenWhen: (previous, current) =>
      previous.authState != current.authState,
      listener: (context, state) {
        final s = state.authState;
        if (s.isLoading) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              const SnackBar(content: Text(AppStrings.creatingAccountInTheBackground)),
            );
        } else if (s.errMsg != null) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(SnackBar(content: Text(s.errMsg!)));
        } else if (s.data != null) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              const SnackBar(content: Text(AppStrings.accountCreatedSuccessfully)),
            );
          // Sign up does not create a session: send the user to Login.
          context.go(AppRoutes.signIn);
        }
      },
      child: Scaffold(
        appBar: AppBar(
          titleSpacing: 0,
          centerTitle: false,
          leading: IconButton(
            icon: const Icon(Icons.chevron_left),
            onPressed: () {
              if (context.canPop()) context.pop();
            },
          ),
          title: const Text(AppStrings.signUpButton, style: TextStyle(fontSize: 16)),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
            child: Form(
              key: _formKey,
              // Errors appear only after the user touches a field, and
              // "confirm password" re-checks when the password changes.
              autovalidateMode: AutovalidateMode.onUserInteraction,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  CustomTextField(
                    label: AppStrings.userNameLabel,
                    hint: AppStrings.userNameHint,
                    controller: _username,
                    validator: Validators.username,
                  ),
                  gap,
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: CustomTextField(
                          label: AppStrings.firstNameLabel,
                          hint: AppStrings.firstNameHint,
                          controller: _firstName,
                          validator: Validators.name,
                        ),
                      ),
                      hGap,
                      Expanded(
                        child: CustomTextField(
                          label: AppStrings.lastNameLabel,
                          hint: AppStrings.lastNameHint,
                          controller: _lastName,
                          validator: Validators.name,
                        ),
                      ),
                    ],
                  ),
                  gap,
                  CustomTextField(
                    label: AppStrings.emailLabel,
                    hint: AppStrings.emailHint,
                    controller: _email,
                    keyboardType: TextInputType.emailAddress,
                    validator: Validators.email,
                  ),
                  gap,
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: CustomTextField(
                          label: AppStrings.passwordLabel,
                          hint: AppStrings.passwordHint,
                          controller: _password,
                          isPassword: true,
                          validator: Validators.password,
                        ),
                      ),
                      hGap,
                      Expanded(
                        child: CustomTextField(
                          label: AppStrings.confirmNewPasswordLabel,
                          hint: AppStrings.confirmPasswordHint,
                          controller: _confirmPassword,
                          isPassword: true,
                          validator: (v) =>
                              Validators.confirmPassword(v, _password.text),
                        ),
                      ),
                    ],
                  ),
                  gap,
                  CustomTextField(
                    label: AppStrings.phoneNumberLabel ,
                    hint: AppStrings.phoneNumberHint,
                    controller: _phone,
                    keyboardType: TextInputType.phone,
                    textInputAction: TextInputAction.done,
                    validator: Validators.phone,
                  ),
                  const SizedBox(height: 40),

                  // Rebuilds on loading changes (bloc) and on every keystroke
                  // (controllers) so the button turns blue when valid.
                  BlocBuilder<AuthViewModel, AuthState>(
                    buildWhen: (p, c) =>
                    p.authState.isLoading != c.authState.isLoading,
                    builder: (context, state) {
                      return ListenableBuilder(
                        listenable: Listenable.merge(_controllers),
                        builder: (context, _) => CustomAuthButton(
                          title: AppStrings.signUpTitle,
                          isLoading: state.authState.isLoading,
                          onPressed: _isFormValid ? _submit : null,
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 12),
                  AuthFooter(
                    message: AppStrings.alreadyHaveAnAccount,
                    actionText: AppStrings.loginButton,
                    onPressed: () => context.go(AppRoutes.signIn),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
