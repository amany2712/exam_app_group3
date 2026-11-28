import 'package:exam_app/config/di/di.dart';
import 'package:exam_app/core/constants/app_strings.dart';
import 'package:exam_app/features/auth/domain/request_params_class/sign_in_request.dart';
import 'package:exam_app/features/auth/presentation/cubit/auth_event.dart';
import 'package:exam_app/features/auth/presentation/cubit/auth_view_model.dart';
import 'package:exam_app/features/auth/presentation/widgets/custom_auth_button.dart';
import 'package:exam_app/features/auth/presentation/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignInView extends StatefulWidget {
  const SignInView({super.key});

  @override
  State<SignInView> createState() => _SignInViewState();
}

class _SignInViewState extends State<SignInView> {
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AuthViewModel>(
      create: (context) => getIt<AuthViewModel>(),
      child: Builder(
        builder: (innerContext) {
          final cubit = innerContext.read<AuthViewModel>();

          return Scaffold(
            body: Column(
              children: [
                CustomTextField(
                  controller: _email,
                  label: AppStrings.emailLabel,
                  hint: AppStrings.emailHint,
                ),
                CustomTextField(
                  controller: _password,
                  label: AppStrings.passwordLabel,
                  hint: AppStrings.passwordLabel,
                ),
                CustomAuthButton(
                  title: AppStrings.loginButton,
                  onPressed: () {
                    final userData = SignInRequest(
                      email: _email.text,
                      password: _password.text,
                    );
                    cubit.doEvent(SignInEvent(userData));
                    //block l...- block consumer
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}