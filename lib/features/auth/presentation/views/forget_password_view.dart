
import 'package:exam_app/config/go_router/route_configuration.dart';
import 'package:exam_app/core/constants/app_strings.dart';
import 'package:exam_app/core/theme/app_colors.dart';
import 'package:exam_app/features/auth/domain/request_params_class/forget_password_request.dart';
import 'package:exam_app/features/auth/presentation/cubit/auth_event.dart';
import 'package:exam_app/features/auth/presentation/cubit/auth_state.dart';
import 'package:exam_app/features/auth/presentation/cubit/auth_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ForgetPasswordView extends StatefulWidget {


  const ForgetPasswordView({super.key});

  @override
  State<ForgetPasswordView> createState() => _ForgetPasswordViewState();
}

class _ForgetPasswordViewState extends State<ForgetPasswordView> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

   bool _isEmailValid = false;
  

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

   bool _validateEmail(String email) {
    if (email.trim().isEmpty) return false;

    return RegExp(
      r'^[\w\.-]+@([\w-]+\.)+[\w-]{2,4}$',
    ).hasMatch(email.trim());
  }

  void _sendEmail() {
    if (!_formKey.currentState!.validate()) return;

    final request = ForgetPasswordRequest(
      email: _emailController.text.trim(),
    );

    context.read<AuthViewModel>().doEvent(
      ForgetPasswordEvent(request),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.forgetPasswordTitle),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: BlocConsumer<AuthViewModel, AuthState>(
            listenWhen: (previous, current) {
              return previous.forgotPasswordState.data !=
                      current.forgotPasswordState.data ||
                  previous.forgotPasswordState.errMsg !=
                      current.forgotPasswordState.errMsg;
            },
            listener: (context, state) {
              if (state.forgotPasswordState.data != null) {
                context.push(
                  AppRoutes.verifyResetCode,
                  extra: _emailController.text.trim(),
                );
              }

              if (state.forgotPasswordState.errMsg != null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      state.forgotPasswordState.errMsg!,
                    ),
                    backgroundColor: AppColors.txRedColor,
                  ),
                );
              }
            },
            builder: (context, state) {
              final isLoading =
                  state.forgotPasswordState.isLoading;

              return Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      AppStrings.forgetPasswordSubtitle,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),

                    const SizedBox(height: 16),

                    SizedBox(
                      width: double.infinity,
                      child: Text(
                        AppStrings.forgetPasswordDescription,
                        style: Theme.of(context).textTheme.bodyLarge,
                        textAlign: TextAlign.center,
                      ),
                    ),

                    const SizedBox(height: 32),

                    TextFormField(
                      controller: _emailController,
                      keyboardType: TextInputType.emailAddress,
                      decoration: InputDecoration(
                        labelText: AppStrings.emailLabel,
                        hintText: AppStrings.emailHint,
                      ),
                      onChanged: (value) {
                        setState(() {
                          _isEmailValid = _validateEmail(value);
                        });
                      },
                      validator: (value) {
                        if (value == null || value.trim().isEmpty) {
                          return 'Please enter your email';
                        }

                        if (!RegExp(
                          r'^[\w\.-]+@([\w-]+\.)+[\w-]{2,4}$',
                        ).hasMatch(value.trim())) {
                          return 'Please enter a valid email';
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 48),

                    ElevatedButton(
                      onPressed: isLoading ? null : _sendEmail,
                      style: Theme.of(context)
                            .elevatedButtonTheme
                            .style
                            ?.copyWith(
                              backgroundColor: WidgetStatePropertyAll(
                                _isEmailValid
                                    ? AppColors.primaryColor
                                    : AppColors.secondaryColor,
                              ),
                              ),
                      
                      child: isLoading
                          ? const SizedBox(
                              height: 22,
                              width: 22,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: Colors.white,
                              ),
                            )
                          : Text(AppStrings.forgetPasswordButton),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
