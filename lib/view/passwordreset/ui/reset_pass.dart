import 'dart:ui';
import 'package:codereview/view/passwordreset/bloc/passwordresetbloc.dart';
import 'package:codereview/view/passwordreset/bloc/passwordresetevent.dart';
import 'package:codereview/view/passwordreset/bloc/passwordresetstate.dart';
import 'package:codereview/viewmodels/auth_viewmodel.dart';
import 'package:codereview/widgets/components/glass_container.dart';
import 'package:codereview/widgets/components/gradient_button.dart';
import 'package:codereview/widgets/custom.dart';
import 'package:codereview/core/utils/appcolors.dart';
import 'package:codereview/core/utils/appconstants.dart';
import 'package:codereview/core/utils/dimension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ResetPasswordOtpScreen extends StatefulWidget {
  final String email;
  const ResetPasswordOtpScreen({super.key, required this.email});

  @override
  State<ResetPasswordOtpScreen> createState() => _ResetPasswordOtpScreenState();
}

class _ResetPasswordOtpScreenState extends State<ResetPasswordOtpScreen> {
  final _formKey = GlobalKey<FormState>();
  final otpController = TextEditingController();
  final passwordController = TextEditingController();
  bool _isPasswordVisible = false;

  @override
  void dispose() {
    otpController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dimension = Dimension(context);
    final scale = dimension.scale;

    return Scaffold(
      body: Stack(
        children: [
          // Gradient Background
          Container(
            decoration: const BoxDecoration(
              gradient: AppColors.backgroundGradient,
            ),
          ),

          // Decorative Floating Circles
          Positioned(
            top: -100 * scale,
            right: -80 * scale,
            child: GlassContainer(
              width: 250 * scale,
              height: 250 * scale,
              borderRadius: 125 * scale,
              gradient: AppColors.glassGradient,
              child: const SizedBox(),
            ),
          ),

          Positioned(
            bottom: -60 * scale,
            left: -70 * scale,
            child: GlassContainer(
              width: 200 * scale,
              height: 200 * scale,
              borderRadius: 100 * scale,
              gradient: AppColors.glassGradient,
              child: const SizedBox(),
            ),
          ),

          // Main Content
          SafeArea(
            child: BlocConsumer<PasswordResetBloc, PasswordResetState>(
              listener: (context, state) {
                if (state is PasswordResetSuccess) {
                  CustomItems().showCustomSnackBar(
                    context,
                    message: "Password reset successful! Welcome back.",
                    isError: false,
                  );
                  context.go('/auth');
                }
                if (state is PasswordResetError) {
                  CustomItems().showCustomSnackBar(
                    context,
                    message: state.message,
                    isError: true,
                  );
                }
              },
              builder: (context, state) {
                final bool isLoading = state is PasswordResetLoading;

                return SingleChildScrollView(
                  padding: EdgeInsets.symmetric(horizontal: 28 * scale),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(height: 20 * scale),

                        // Back Button
                        GlassContainer(
                          width: 48 * scale,
                          height: 48 * scale,
                          borderRadius: AppConstants.radiusSM,
                          padding: EdgeInsets.zero,
                          child: IconButton(
                            icon: Icon(
                              Icons.arrow_back_rounded,
                              color: AppColors.textPrimary,
                              size: 24 * scale,
                            ),
                            onPressed: () => context.pop(),
                          ),
                        ),

                        SizedBox(height: 40 * scale),

                        // Animated Header
                        TweenAnimationBuilder(
                          tween: Tween<double>(begin: 0, end: 1),
                          duration: AppConstants.animationMedium,
                          curve: AppConstants.animationCurve,
                          builder: (context, value, child) {
                            return Opacity(
                              opacity: value,
                              child: Transform.translate(
                                offset: Offset(0, 20 * (1 - value)),
                                child: child,
                              ),
                            );
                          },
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Icon with Gradient Background
                              Container(
                                padding: EdgeInsets.all(20 * scale),
                                decoration: BoxDecoration(
                                  gradient: AppColors.primaryGradient,
                                  borderRadius: BorderRadius.circular(AppConstants.radiusLG),
                                  boxShadow: AppColors.cardShadow,
                                ),
                                child: Icon(
                                  Icons.lock_reset_rounded,
                                  size: 48 * scale,
                                  color: Colors.white,
                                ),
                              ),

                              SizedBox(height: 32 * scale),

                              Text(
                                "Reset Password",
                                style: TextStyle(
                                  fontFamily: Dimension.fontFamily,
                                  fontSize: dimension.t28,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.textPrimary,
                                ),
                              ),

                              SizedBox(height: 12 * scale),

                              RichText(
                                text: TextSpan(
                                  style: TextStyle(
                                    fontFamily: Dimension.fontFamily,
                                    fontSize: dimension.t16,
                                    color: AppColors.textSecondary,
                                    height: 1.5,
                                  ),
                                  children: [
                                    const TextSpan(
                                      text: "Enter the code sent to ",
                                    ),
                                    TextSpan(
                                      text: widget.email,
                                      style: TextStyle(
                                        fontWeight: FontWeight.w700,
                                        color: AppColors.primary,
                                      ),
                                    ),
                                    const TextSpan(
                                      text: " and set your new password.",
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 40 * scale),

                        // OTP Label
                        Text(
                          "Verification Code",
                          style: TextStyle(
                            fontFamily: Dimension.fontFamily,
                            fontSize: dimension.t14,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),

                        SizedBox(height: 12 * scale),

                        // Glass OTP Input
                        ClipRRect(
                          borderRadius: BorderRadius.circular(AppConstants.radiusLG),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                            child: Container(
                              decoration: BoxDecoration(
                                gradient: AppColors.glassGradient,
                                borderRadius: BorderRadius.circular(AppConstants.radiusLG),
                                border: Border.all(
                                  color: AppColors.glassBorder,
                                  width: AppConstants.glassBorderWidth,
                                ),
                              ),
                              child: TextFormField(
                                controller: otpController,
                                validator: AuthViewModel.otp,
                                keyboardType: TextInputType.number,
                                maxLength: 6,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontFamily: Dimension.fontFamily,
                                  fontSize: 24 * scale,
                                  letterSpacing: 12,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.textPrimary,
                                ),
                                decoration: InputDecoration(
                                  counterText: "",
                                  hintText: "000000",
                                  hintStyle: TextStyle(
                                    fontFamily: Dimension.fontFamily,
                                    color: AppColors.textSecondary.withOpacity(0.3),
                                  ),
                                  filled: false,
                                  border: InputBorder.none,
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(AppConstants.radiusLG),
                                    borderSide: BorderSide(color: AppColors.primary, width: 2.0),
                                  ),
                                  errorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(AppConstants.radiusLG),
                                    borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
                                  ),
                                  focusedErrorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(AppConstants.radiusLG),
                                    borderSide: const BorderSide(color: Colors.redAccent, width: 2.0),
                                  ),
                                  errorStyle: TextStyle(
                                    fontFamily: Dimension.fontFamily,
                                    fontSize: 13 * scale,
                                    color: Colors.redAccent,
                                    letterSpacing: 0,
                                  ),
                                  contentPadding: EdgeInsets.symmetric(
                                    vertical: 20 * scale,
                                    horizontal: 20 * scale,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),

                        SizedBox(height: 24 * scale),

                        // Password Label
                        Text(
                          "New Password",
                          style: TextStyle(
                            fontFamily: Dimension.fontFamily,
                            fontSize: dimension.t14,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),

                        SizedBox(height: 12 * scale),

                        // Glass Password Input
                        ClipRRect(
                          borderRadius: BorderRadius.circular(AppConstants.radiusLG),
                          child: BackdropFilter(
                            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                            child: Container(
                              decoration: BoxDecoration(
                                gradient: AppColors.glassGradient,
                                borderRadius: BorderRadius.circular(AppConstants.radiusLG),
                                border: Border.all(
                                  color: AppColors.glassBorder,
                                  width: AppConstants.glassBorderWidth,
                                ),
                              ),
                              child: TextFormField(
                                controller: passwordController,
                                validator: AuthViewModel.password,
                                obscureText: !_isPasswordVisible,
                                style: TextStyle(
                                  fontFamily: Dimension.fontFamily,
                                  fontSize: 16 * scale,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.textPrimary,
                                ),
                                decoration: InputDecoration(
                                  prefixIcon: Icon(
                                    Icons.lock_outline_rounded,
                                    size: 22 * scale,
                                    color: AppColors.textSecondary,
                                  ),
                                  suffixIcon: IconButton(
                                    icon: Icon(
                                      _isPasswordVisible
                                          ? Icons.visibility_outlined
                                          : Icons.visibility_off_outlined,
                                      size: 22 * scale,
                                      color: AppColors.textSecondary,
                                    ),
                                    onPressed: () =>
                                        setState(() => _isPasswordVisible = !_isPasswordVisible),
                                  ),
                                  hintText: "At least 8 characters",
                                  hintStyle: TextStyle(
                                    fontFamily: Dimension.fontFamily,
                                    color: AppColors.textSecondary,
                                    fontWeight: FontWeight.w400,
                                  ),
                                  filled: false,
                                  border: InputBorder.none,
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(AppConstants.radiusLG),
                                    borderSide: BorderSide(color: AppColors.primary, width: 2.0),
                                  ),
                                  errorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(AppConstants.radiusLG),
                                    borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
                                  ),
                                  focusedErrorBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(AppConstants.radiusLG),
                                    borderSide: const BorderSide(color: Colors.redAccent, width: 2.0),
                                  ),
                                  errorStyle: TextStyle(
                                    fontFamily: Dimension.fontFamily,
                                    fontSize: 13 * scale,
                                    color: Colors.redAccent,
                                  ),
                                  contentPadding: EdgeInsets.symmetric(
                                    vertical: 20 * scale,
                                    horizontal: 20 * scale,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),

                        SizedBox(height: 40 * scale),

                        // Action Button
                        GradientButton(
                          label: "Confirm New Password",
                          icon: Icons.check_circle_rounded,
                          onPressed: isLoading
                              ? null
                              : () {
                                  if (_formKey.currentState!.validate()) {
                                    context.read<PasswordResetBloc>().add(
                                          ResetPasswordRequested(
                                            widget.email,
                                            otpController.text.trim(),
                                            passwordController.text.trim(),
                                          ),
                                        );
                                  }
                                },
                          isLoading: isLoading,
                          gradient: AppColors.primaryGradient,
                          height: 62 * scale,
                          borderRadius: AppConstants.radiusLG,
                        ),

                        SizedBox(height: 24 * scale),

                        // Resend Code
                        Center(
                          child: TextButton(
                            onPressed: () {
                              // Add resend OTP functionality here if needed
                              CustomItems().showCustomSnackBar(
                                context,
                                message: "Resend code feature coming soon",
                                isError: false,
                              );
                            },
                            child: Text(
                              "Didn't receive code? Resend",
                              style: TextStyle(
                                fontFamily: Dimension.fontFamily,
                                fontSize: 16 * scale,
                                fontWeight: FontWeight.w700,
                                color: AppColors.primary,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
