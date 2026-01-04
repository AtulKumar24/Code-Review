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

class ForgotPasswordScreen extends StatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    emailController.dispose();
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
            left: -80 * scale,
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
            right: -70 * scale,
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
            child: Form(
              key: _formKey,
              child: BlocConsumer<PasswordResetBloc, PasswordResetState>(
                listener: (context, state) {
                  if (state is ForgotPasswordOtpSent) {
                    final email = emailController.text.trim();
                    CustomItems().showCustomSnackBar(
                      context,
                      message: "OTP sent to $email. Please check your inbox.",
                      isError: false,
                    );
                    context.push('/rePa', extra: email);
                  } else if (state is PasswordResetError) {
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
                                  Icons.mark_email_unread_rounded,
                                  size: 48 * scale,
                                  color: Colors.white,
                                ),
                              ),

                              SizedBox(height: 32 * scale),

                              Text(
                                "Forgot Password?",
                                style: TextStyle(
                                  fontFamily: Dimension.fontFamily,
                                  fontSize: dimension.t28,
                                  fontWeight: FontWeight.w800,
                                  color: AppColors.textPrimary,
                                ),
                              ),

                              SizedBox(height: 12 * scale),

                              Text(
                                "No worries! Enter your email address below and we will send you a 6-digit verification code.",
                                style: TextStyle(
                                  fontFamily: Dimension.fontFamily,
                                  fontSize: dimension.t16,
                                  color: AppColors.textSecondary,
                                  height: 1.5,
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(height: 40 * scale),

                        // Email Label
                        Text(
                          "Email Address",
                          style: TextStyle(
                            fontFamily: Dimension.fontFamily,
                            fontSize: dimension.t14,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textPrimary,
                          ),
                        ),

                        SizedBox(height: 12 * scale),

                        // Glass Email Input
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
                                controller: emailController,
                                validator: AuthViewModel.email,
                                keyboardType: TextInputType.emailAddress,
                                enabled: !isLoading,
                                style: TextStyle(
                                  fontFamily: Dimension.fontFamily,
                                  fontSize: 16 * scale,
                                  fontWeight: FontWeight.w600,
                                  color: AppColors.textPrimary,
                                ),
                                decoration: InputDecoration(
                                  hintText: "example@gmail.com",
                                  hintStyle: TextStyle(
                                    fontFamily: Dimension.fontFamily,
                                    color: AppColors.textSecondary,
                                    fontWeight: FontWeight.w400,
                                  ),
                                  prefixIcon: Icon(
                                    Icons.email_outlined,
                                    size: 22 * scale,
                                    color: AppColors.textSecondary,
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

                        SizedBox(height: 32 * scale),

                        // Submit Button
                        GradientButton(
                          label: "Send Verification Code",
                          icon: Icons.send_rounded,
                          onPressed: isLoading
                              ? null
                              : () {
                                  if (_formKey.currentState!.validate()) {
                                    final email = emailController.text.trim();
                                    context.read<PasswordResetBloc>().add(
                                          ForgotPasswordRequested(email),
                                        );
                                  }
                                },
                          isLoading: isLoading,
                          gradient: AppColors.primaryGradient,
                          height: 62 * scale,
                          borderRadius: AppConstants.radiusLG,
                        ),

                        SizedBox(height: 24 * scale),

                        // Back to Login
                        Center(
                          child: TextButton(
                            onPressed: () => context.pop(),
                            child: Text(
                              "Back to Login",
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
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
