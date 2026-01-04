import 'dart:io';
import 'dart:ui';
import 'package:codereview/viewmodels/auth_viewmodel.dart';
import 'package:codereview/widgets/components/glass_container.dart';
import 'package:codereview/widgets/components/gradient_button.dart';
import 'package:codereview/core/utils/appcolors.dart';
import 'package:codereview/core/utils/appconstants.dart';
import 'package:codereview/core/utils/dimension.dart';
import 'package:codereview/widgets/custom.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:lottie/lottie.dart';
import 'package:codereview/core/network/canceltoken.dart';
import 'package:codereview/view/auth/bloc/auth_bloc.dart';
import 'package:codereview/view/auth/bloc/auth_event.dart';
import 'package:codereview/view/auth/bloc/auth_state.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final AuthViewModel authViewModel = AuthViewModel();
  late CancelToken cancelToken;
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  File? selectedImage;
  File? convertedImage;

  @override
  void initState() {
    cancelToken = CancelToken();
    super.initState();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    cancelToken.cancel();
    super.dispose();
  }

  void onPickImage() async {
    final picked = await CustomItems().pickProfileImage();
    if (picked != null) {
      final converted = await compute(CustomItems().convertJPEG, picked);
      setState(() {
        selectedImage = picked;
        convertedImage = converted;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    Dimension dimension = Dimension(context);
    double scale = dimension.scale;

    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthUiState &&
            state.errorMessage != null &&
            state.errorMessage!.isNotEmpty) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(state.errorMessage!),
                backgroundColor: Colors.redAccent,
                behavior: SnackBarBehavior.floating,
              ),
            );
        }
        if (state is AuthAuthenticated) context.go("/home");
      },
      builder: (context, state) {
        if (state is AuthLoading || state is AuthInitial) {
          return Scaffold(
            body: Stack(
              children: [
                Container(
                  decoration: const BoxDecoration(
                    gradient: AppColors.backgroundGradient,
                  ),
                ),
                Center(
                  child: Lottie.asset('assets/loaders/apploader.json', height: 120 * scale),
                ),
              ],
            ),
          );
        }

        if (state is AuthUiState) {
          final isLogin = state.mode == AuthScreenMode.login;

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
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    padding: EdgeInsets.symmetric(horizontal: 28 * scale),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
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
                                // Logo with Gradient
                                ShaderMask(
                                  shaderCallback: (bounds) =>
                                      AppColors.primaryGradient.createShader(bounds),
                                  child: Text(
                                    "CodeReview",
                                    style: TextStyle(
                                      fontFamily: Dimension.fontFamily,
                                      fontSize: 32 * scale,
                                      fontWeight: FontWeight.w800,
                                      color: Colors.white,
                                    ),
                                  ),
                                ),
                                SizedBox(height: 16 * scale),
                                Text(
                                  isLogin ? "Welcome\nBack" : "Create\nAccount",
                                  style: TextStyle(
                                    fontFamily: Dimension.fontFamily,
                                    fontSize: 40 * scale,
                                    fontWeight: FontWeight.w800,
                                    color: AppColors.textPrimary,
                                    height: 1.1,
                                    letterSpacing: -1.5,
                                  ),
                                ),
                                SizedBox(height: 12 * scale),
                                Container(
                                  height: 6 * scale,
                                  width: 45 * scale,
                                  decoration: BoxDecoration(
                                    gradient: AppColors.primaryGradient,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          SizedBox(height: 32 * scale),

                          // Profile Image Picker (Signup only)
                          if (!isLogin) ...[
                            Align(
                              alignment: Alignment.center,
                              child: GestureDetector(
                                onTap: onPickImage,
                                child: GlassContainer(
                                  width: 90 * scale,
                                  height: 90 * scale,
                                  borderRadius: 45 * scale,
                                  padding: EdgeInsets.all(3 * scale),
                                  child: convertedImage == null
                                      ? Container(
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            gradient: AppColors.glassGradient,
                                          ),
                                          child: Icon(
                                            Icons.add_a_photo_rounded,
                                            size: 36 * scale,
                                            color: AppColors.primary,
                                          ),
                                        )
                                      : ClipOval(
                                          child: Image.file(
                                            selectedImage!,
                                            fit: BoxFit.cover,
                                            width: 84 * scale,
                                            height: 84 * scale,
                                          ),
                                        ),
                                ),
                              ),
                            ),
                            SizedBox(height: 24 * scale),
                          ],

                          // Input Fields with Glass Effect
                          if (!isLogin) ...[
                            _buildGlassInputField(
                              controller: _nameController,
                              hint: "Full Name",
                              icon: Icons.person_outline_rounded,
                              scale: scale,
                              dimension: dimension,
                              isPassword: false,
                              isObscured: false,
                            ),
                            SizedBox(height: 16 * scale),
                          ],

                          _buildGlassInputField(
                            controller: _emailController,
                            hint: "Email Address",
                            icon: Icons.alternate_email_rounded,
                            scale: scale,
                            dimension: dimension,
                            keyboardType: TextInputType.emailAddress,
                            isPassword: false,
                            isObscured: false,
                            validator: AuthViewModel.email,
                          ),
                          SizedBox(height: 16 * scale),

                          _buildGlassInputField(
                            controller: _passwordController,
                            hint: "Password",
                            icon: Icons.lock_outline_rounded,
                            scale: scale,
                            dimension: dimension,
                            isPassword: true,
                            isObscured: state.isObscure,
                          ),

                          if (isLogin)
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton(
                                onPressed: () => context.push('/foPa'),
                                child: Text(
                                  "Forgot Password?",
                                  style: TextStyle(
                                    fontFamily: Dimension.fontFamily,
                                    fontWeight: FontWeight.w700,
                                    color: AppColors.primary,
                                    fontSize: 15 * scale,
                                  ),
                                ),
                              ),
                            ),

                          SizedBox(height: 32 * scale),

                          // Gradient Action Button
                          GradientButton(
                            label: isLogin ? "Sign In" : "Get Started",
                            icon: isLogin ? Icons.login_rounded : Icons.rocket_launch_rounded,
                            onPressed: state.isLoading ? null : () => _handleAuth(context, isLogin),
                            isLoading: state.isLoading,
                            gradient: AppColors.primaryGradient,
                            height: 62 * scale,
                            borderRadius: AppConstants.radiusLG,
                          ),

                          SizedBox(height: 24 * scale),

                          // Toggle Auth Mode
                          Center(
                            child: GestureDetector(
                              onTap: () => context.read<AuthBloc>().add(ToggleAuthMode()),
                              child: Padding(
                                padding: const EdgeInsets.all(12.0),
                                child: RichText(
                                  text: TextSpan(
                                    style: TextStyle(
                                      fontFamily: Dimension.fontFamily,
                                      fontSize: 16 * scale,
                                      color: AppColors.textSecondary,
                                    ),
                                    children: [
                                      TextSpan(
                                        text: isLogin
                                            ? "New to CodeReview? "
                                            : "Already have an account? ",
                                      ),
                                      TextSpan(
                                        text: isLogin ? "Sign Up" : "Log In",
                                        style: TextStyle(
                                          fontWeight: FontWeight.bold,
                                          color: AppColors.primary,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),

                          SizedBox(height: 24 * scale),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          );
        }
        return const Scaffold(body: Center(child: Text("Unexpected State")));
      },
    );
  }

  Widget _buildGlassInputField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    required double scale,
    required Dimension dimension,
    required bool isPassword,
    required bool isObscured,
    String? Function(String?)? validator,
    TextInputType? keyboardType,
  }) {
    return ClipRRect(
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
            controller: controller,
            validator: validator,
            obscureText: isObscured,
            keyboardType: keyboardType,
            autovalidateMode: AutovalidateMode.onUserInteraction,
            style: TextStyle(
              fontFamily: Dimension.fontFamily,
              fontSize: 16 * scale,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
            decoration: InputDecoration(
              prefixIcon: Icon(icon, color: AppColors.textSecondary, size: 22 * scale),
              hintText: hint,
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
              suffixIcon: isPassword
                  ? IconButton(
                      onPressed: () => context.read<AuthBloc>().add(ToggleObscure()),
                      icon: Icon(
                        isObscured
                            ? Icons.visibility_off_outlined
                            : Icons.visibility_outlined,
                        color: AppColors.textSecondary,
                        size: 20 * scale,
                      ),
                    )
                  : null,
            ),
          ),
        ),
      ),
    );
  }

  void _handleAuth(BuildContext context, bool isLogin) {
    if (!_formKey.currentState!.validate()) return;
    final email = _emailController.text.trim().toLowerCase();
    final password = _passwordController.text.trim();
    final name = _nameController.text.trim();

    if (isLogin) {
      context.read<AuthBloc>().add(SubmitLogin(email, password));
    } else {
      if (convertedImage != null) {
        context.read<AuthBloc>().add(
              SubmitSignup(name, email, password, convertedImage),
            );
      } else {
        context.read<AuthBloc>().add(
              SubmitSignup(name, email, password, selectedImage),
            );
      }
    }
  }
}
