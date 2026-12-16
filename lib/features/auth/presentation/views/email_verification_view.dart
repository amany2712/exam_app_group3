
import 'package:exam_app/config/di/di.dart';
import 'package:exam_app/config/go_router/route_configuration.dart';
import 'package:exam_app/core/constants/app_strings.dart';
import 'package:exam_app/core/extensions/media_query_extension.dart';
import 'package:exam_app/core/theme/app_colors.dart';
import 'package:exam_app/features/auth/domain/request_params_class/forget_password_request.dart';
import 'package:exam_app/features/auth/domain/request_params_class/verify_reset_code_request.dart';
import 'package:exam_app/features/auth/presentation/cubit/auth_event.dart';
import 'package:exam_app/features/auth/presentation/cubit/auth_state.dart';
import 'package:exam_app/features/auth/presentation/cubit/auth_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class EmailVerificationView extends StatefulWidget {
  final String email;

  const EmailVerificationView({
    super.key,
    required this.email,
  });

  @override
  State<EmailVerificationView> createState() =>
      _EmailVerificationViewState();
}

class _EmailVerificationViewState
    extends State<EmailVerificationView> {
  final List<TextEditingController> _controllers =
      List.generate(4, (_) => TextEditingController());

  final List<FocusNode> _focusNodes =
      List.generate(4, (_) => FocusNode());

  String get _otp {
    return _controllers.map((controller) => controller.text).join();
  }

  bool get _isOtpComplete => _otp.length == 4;

  // ================= VERIFY CODE =================

  void _verifyCode(BuildContext context) {
  if (_otp.length != 4) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Please enter the verification code'),
      ),
    );
    return;
  }

  context.read<AuthViewModel>().doEvent(
    VerifyResetCodeEvent(
      VerifyResetCodeRequest(resetCode: _otp),
    ),
  );
}

  // ================= RESEND CODE =================

 void _resendCode(BuildContext context) {
  context.read<AuthViewModel>().doEvent(
    ForgetPasswordEvent(
      ForgetPasswordRequest(email: widget.email),
    ),
  );
}

  @override
  void dispose() {
    for (final controller in _controllers) {
      controller.dispose();
    }

    for (final node in _focusNodes) {
      node.dispose();
    }

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final otpDecoration = Theme.of(context)
        .inputDecorationTheme
        .copyWith(
          filled: true,
          fillColor: AppColors.lightBlueColor,
          contentPadding: EdgeInsets.zero,
          counterStyle: const TextStyle(),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(
              color: AppColors.primaryColor,
              width: 1.5,
            ),
          ),
        );

    return BlocProvider<AuthViewModel>(
          create: (_) => getIt<AuthViewModel>(), 
    child: Scaffold(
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
              return previous.verifyResetCodeState.data !=
                      current.verifyResetCodeState.data ||
                  previous.verifyResetCodeState.errMsg !=
                      current.verifyResetCodeState.errMsg ||
                  previous.forgotPasswordState.data !=
                      current.forgotPasswordState.data ||
                  previous.forgotPasswordState.errMsg !=
                      current.forgotPasswordState.errMsg;
            },
            listener: (context, state) {
              // Verify Code Success
              if (state.verifyResetCodeState.data != null) {
                context.push(
                  AppRoutes.resetPassword,
                  extra: widget.email,
                );
              }

              // Verify Code Error
              if (state.verifyResetCodeState.errMsg != null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(
                      state.verifyResetCodeState.errMsg!,
                    ),
                    backgroundColor: AppColors.txRedColor,
                  ),
                );
              }

              // Resend Code Success
              if (state.forgotPasswordState.data != null) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      AppStrings.verificationCodeSentSuccess,
                    ),
                    backgroundColor: AppColors.txGreenColor,
                  ),
                );
              }

              // Resend Code Error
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
              final isVerifyLoading =
                  state.verifyResetCodeState.isLoading;

              final isResending =
                  state.forgotPasswordState.isLoading;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    AppStrings.emailVerificationSubtitle,
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),

                  const SizedBox(height: 16),

                  SizedBox(
                    width: double.infinity,
                    child: Text(
                      AppStrings.emailVerificationDescription,
                      style: Theme.of(context).textTheme.bodyLarge,
                      textAlign: TextAlign.center,
                      maxLines: 3,
                    ),
                  ),

                  const SizedBox(height: 32),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: List.generate(4, (index) {
                      return SizedBox(
                        width: context.screenWidth * 0.20,
                        height: context.screenHeight * 0.08,
                        child: TextFormField(
                          controller: _controllers[index],
                          focusNode: _focusNodes[index],
                          keyboardType: TextInputType.number,
                          textAlign: TextAlign.center,
                          maxLength: 1,
                          decoration: const InputDecoration(
                            counterText: '',
                          ).applyDefaults(otpDecoration),
                          onChanged: (value) {
                            setState(() {});

                            if (value.isNotEmpty && index < 3) {
                              _focusNodes[index + 1].requestFocus();
                            } else if (value.isEmpty && index > 0) {
                              _focusNodes[index - 1].requestFocus();
                            }
                          },
                        ),
                      );
                    }),
                  ),

                  const SizedBox(height: 32),

                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _isOtpComplete
                          ? AppColors.primaryColor
                          : AppColors.secondaryColor,
                    ),
                    onPressed:
                        isVerifyLoading ||
                                isResending ||
                                !_isOtpComplete
                            ? null
                            : () => _verifyCode(context),
                    child: isVerifyLoading
                        ? const SizedBox(
                            height: 22,
                            width: 22,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Text(AppStrings.verifyCodeTitle),
                  ),

                  const SizedBox(height: 24),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        AppStrings.resendCodeQ,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),

                      const SizedBox(width: 4),

                      GestureDetector(
                        onTap: isResending || isVerifyLoading
                            ? null
                            : () => _resendCode(context),
                        child: isResending
                            ? const SizedBox(
                                width: 18,
                                height: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                ),
                              )
                            : Text(
                                AppStrings.resendCode,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                      color: AppColors.primaryColor,
                                      decoration:
                                          TextDecoration.underline,
                                    ),
                              ),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),
        ),
      ),
    ));
  }
}
