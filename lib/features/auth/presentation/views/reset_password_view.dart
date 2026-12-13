
import 'package:exam_app/config/go_router/route_configuration.dart';
import 'package:exam_app/core/constants/app_strings.dart';
import 'package:exam_app/core/theme/app_colors.dart';
import 'package:exam_app/features/auth/domain/request_params_class/reset_password_request.dart';
import 'package:exam_app/features/auth/presentation/cubit/auth_event.dart';
import 'package:exam_app/features/auth/presentation/cubit/auth_state.dart';
import 'package:exam_app/features/auth/presentation/cubit/auth_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ResetPasswordView extends StatefulWidget {
  final String email;

  const ResetPasswordView({
    super.key,
    required this.email,
  });

  @override
  State<ResetPasswordView> createState() => _ResetPasswordViewState();
}

class _ResetPasswordViewState extends State<ResetPasswordView> {
  final _formKey = GlobalKey<FormState>();

  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  bool _isPasswordValid = false;

  bool get _isFormValid {
    return _passwordController.text.length >= 6 &&
        _confirmPasswordController.text.isNotEmpty &&
        _passwordController.text == _confirmPasswordController.text;
  }

  void _resetPassword() {
    if (!_formKey.currentState!.validate()) return;

    final request = ResetPasswordRequest(
      email: widget.email,
      newPassword: _passwordController.text,
    );

    context.read<AuthViewModel>().doEvent(
      ResetPasswordEvent(request),
    );
  }

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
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
              return previous.resetPasswordState.data !=
                      current.resetPasswordState.data ||
                  previous.resetPasswordState.errMsg !=
                      current.resetPasswordState.errMsg;
            },
            listener: (context, state) {
              if (state.resetPasswordState.data != null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    backgroundColor: AppColors.txGreenColor,
                    content: Text(
                      state.resetPasswordState.data!.message ??
                          AppStrings.resetPasswordSuccess,
                    
                          
                    ),
                  ),
                );

                context.go(AppRoutes.signIn);
              }

              if (state.resetPasswordState.errMsg != null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      state.resetPasswordState.errMsg!,
                    ),
                    backgroundColor: AppColors.txRedColor,
                  ),
                );
              }
            },
            builder: (context, state) {
              final isLoading =
                  state.resetPasswordState.isLoading;

              return Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      AppStrings.resetPasswordSubtitle,
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),

                    const SizedBox(height: 16),

                    SizedBox(
                      width: double.infinity,
                      child: Text(
                        AppStrings.resetPasswordDescription,
                        style: Theme.of(context).textTheme.bodyLarge,
                        textAlign: TextAlign.center,
                      ),
                    ),

                    const SizedBox(height: 32),

                    TextFormField(
                      controller: _passwordController,
                      obscureText: _obscurePassword,
                      onChanged: (value) {
                        setState(() {
                          _isPasswordValid = _isFormValid;
                        });
                      },
                      decoration: InputDecoration(
                        labelText: AppStrings.newPasswordLabel,
                        hintText: AppStrings.newPasswordHint,
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              _obscurePassword = !_obscurePassword;
                            });
                          },
                          icon: Icon(
                            _obscurePassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return AppStrings.newPasswordError;
                        }

                        if (value.length < 6) {
                          return AppStrings.passwordError;
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 24),

                    TextFormField(
                      controller: _confirmPasswordController,
                      obscureText: _obscureConfirmPassword,
                      onChanged: (value) {
                        setState(() {
                          _isPasswordValid = _isFormValid;
                        });
                      },
                      decoration: InputDecoration(
                        labelText: AppStrings.confirmNewPasswordLabel,
                        hintText: AppStrings.confirmNewPasswordHint,
                        suffixIcon: IconButton(
                          onPressed: () {
                            setState(() {
                              _obscureConfirmPassword =
                                  !_obscureConfirmPassword;
                            });
                          },
                          icon: Icon(
                            _obscureConfirmPassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                          ),
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return AppStrings.confirmPasswordError;
                        }

                        if (value != _passwordController.text) {
                          return AppStrings.passwordsDoNotMatchError;
                        }

                        return null;
                      },
                    ),

                    const SizedBox(height: 48),

                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: isLoading || !_isPasswordValid
                            ? null
                            : _resetPassword,
                        style: Theme.of(context)
                            .elevatedButtonTheme
                            .style
                            ?.copyWith(
                              backgroundColor: WidgetStatePropertyAll(
                                _isPasswordValid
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
