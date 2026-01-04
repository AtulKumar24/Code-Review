import 'dart:ui';
import 'package:codereview/core/network/apiclient.dart';
import 'package:codereview/core/services/authsevice.dart';
import 'package:codereview/core/services/code_review_services.dart';
import 'package:codereview/core/services/storage/usercache.dart';
import 'package:codereview/data/repositories/auth_repositories.dart';
import 'package:codereview/data/repositories/authrepositoryimp.dart';
import 'package:codereview/data/repositories/code_review_imp.dart';
import 'package:codereview/view/Home/bloc/code_bloc.dart';
import 'package:codereview/view/Home/bloc/code_event.dart';
import 'package:codereview/view/Home/bloc/code_state.dart';
import 'package:codereview/view/Home/ui/resultscreen.dart';
import 'package:codereview/widgets/components/glass_container.dart';
import 'package:codereview/widgets/components/gradient_button.dart';
import 'package:codereview/widgets/components/language_chip_selector.dart';
import 'package:codereview/core/utils/appcolors.dart';
import 'package:codereview/core/utils/appconstants.dart';
import 'package:codereview/core/utils/dimension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String selectedLanguage = 'Dart';
  final TextEditingController _codeController = TextEditingController();
  final FocusNode _codeFocusNode = FocusNode();
  bool _isFocused = false;
  final List<String> languages = ["Python", "C++", "Java", "Dart", "JavaScript"];

  @override
  void initState() {
    super.initState();
    _codeFocusNode.addListener(() {
      setState(() => _isFocused = _codeFocusNode.hasFocus);
    });
  }

  @override
  void dispose() {
    _codeController.dispose();
    _codeFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dimension = Dimension(context);
    final scale = dimension.scale;

    return BlocConsumer<CodeBloc, CodeState>(
      listener: (context, state) {
        if (state is CodeSuccess) {
          // NAVIGATE ON SUCCESS
          context.push('/result' , extra: state.result);
        } else if (state is CodeError) {
          // SHOW ERROR SNACKBAR
          String message = state.message.contains("429")
              ? "Daily limit reached. Try again tomorrow!"
              : state.message;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(message), backgroundColor: Colors.redAccent),
          );
        }
      },
      builder: (context, state) {
        bool isLoading = state is CodeLoading;

        return Scaffold(
          body: Stack(
            children: [
              SafeArea(
                child: Column(
                  children: [
                    _buildAppBar(dimension, scale),
                    Expanded(
                      child: SingleChildScrollView(
                        padding: EdgeInsets.all(20 * scale),
                        child: Column(
                          children: [
                            _buildHeader(dimension, scale),
                            SizedBox(height: 24 * scale),
                            _buildCodeInputArea(dimension, scale),
                            SizedBox(height: 20 * scale),
                            _buildLanguageSelector(dimension, scale),
                            SizedBox(height: 24 * scale),

                            // UPDATED ANALYZE BUTTON
                            GradientButton(
                              label: "Analyze Code",
                              icon: Icons.auto_awesome_rounded,
                              onPressed: () {
                                final code = _codeController.text.trim();
                                debugPrint("code : $code");
                                if (code.isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text("Code cannot be empty"), backgroundColor: Colors.redAccent),
                                  );
                                }
                                context.read<CodeBloc>().add(
                                  CodeReview(code, selectedLanguage),
                                );
                              },
                              isLoading: isLoading, // Controlled by BLoC state
                              gradient: AppColors.primaryGradient,
                              height: 64 * scale,
                              borderRadius: AppConstants.radiusLG,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildAppBar(Dimension dimension, double scale) {
    return Container(
      height: 70 * scale,
      padding: EdgeInsets.symmetric(horizontal: 20 * scale),
      child: ClipRRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  AppColors.glassSurface,
                  AppColors.glassSurface.withOpacity(0.8),
                ],
              ),
              border: const Border(
                bottom: BorderSide(
                  color: AppColors.glassBorder,
                  width: 1,
                ),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Logo with Gradient
                ShaderMask(
                  shaderCallback: (bounds) =>
                      AppColors.primaryGradient.createShader(bounds),
                  child: Text(
                    "CodeReview",
                    style: TextStyle(
                      fontFamily: Dimension.fontFamily,
                      fontSize: 28 * scale,
                      fontWeight: FontWeight.w800,
                      color: Colors.white,
                    ),
                  ),
                ),

                // Action Icons
                Row(
                  children: [
                    _buildIconButton(Icons.history_rounded, scale),
                    SizedBox(width: 12 * scale),
                    GestureDetector(
                        onTap: ()=> context.push('/profile'),
                        child: _buildIconButton(Icons.person_outline_rounded, scale)),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildIconButton(IconData icon, double scale) {
    return GlassContainer(
      padding: EdgeInsets.all(8 * scale),
      borderRadius: AppConstants.radiusSM,
      child: Icon(
        icon,
        color: AppColors.textPrimary,
        size: AppConstants.iconMD * scale,
      ),
    );
  }

  Widget _buildHeader(Dimension dimension, double scale) {
    return TweenAnimationBuilder(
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
          Text(
            "Get Expert Feedback",
            style: TextStyle(
              fontFamily: Dimension.fontFamily,
              fontSize: dimension.t28,
              fontWeight: FontWeight.w800,
              color: AppColors.textPrimary,
            ),
          ),
          SizedBox(height: 8 * scale),
          Text(
            "Paste your code snippet and get AI-powered insights",
            style: TextStyle(
              fontFamily: Dimension.fontFamily,
              fontSize: dimension.t16,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCodeInputArea(Dimension dimension, double scale) {
    return AnimatedContainer(
      duration: AppConstants.animationFast,
      height: 300 * scale,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppConstants.radiusLG),
        border: Border.all(
          color: _isFocused ? AppColors.primary : AppColors.glassBorder,
          width: _isFocused ? 2.0 : AppConstants.glassBorderWidth,
        ),
        boxShadow: _isFocused ? AppColors.elevatedShadow : AppColors.cardShadow,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppConstants.radiusLG),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: Container(
            decoration: BoxDecoration(
              gradient: AppColors.glassGradient,
              borderRadius: BorderRadius.circular(AppConstants.radiusLG),
            ),
            padding: EdgeInsets.all(16 * scale),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Row(
                  children: [
                    Container(
                      padding: EdgeInsets.all(8 * scale),
                      decoration: BoxDecoration(
                        gradient: AppColors.primaryGradient,
                        borderRadius: BorderRadius.circular(AppConstants.radiusSM),
                      ),
                      child: Icon(
                        Icons.code_rounded,
                        color: Colors.white,
                        size: AppConstants.iconSM,
                      ),
                    ),
                    SizedBox(width: 12 * scale),
                    Text(
                      "Code Input",
                      style: TextStyle(
                        fontFamily: Dimension.fontFamily,
                        fontSize: dimension.t16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 12 * scale),

                // Code TextField
                Expanded(
                  child: TextField(
                    controller: _codeController,
                    focusNode: _codeFocusNode,
                    maxLines: null,
                    expands: true,
                    style: TextStyle(
                      fontFamily: 'monospace',
                      fontSize: 14 * scale,
                      color: AppColors.textPrimary,
                    ),
                    decoration: InputDecoration(
                      hintText: "// Paste your code here...",
                      border: InputBorder.none,
                      hintStyle: TextStyle(
                        fontFamily: 'monospace',
                        color: AppColors.textSecondary.withOpacity(0.6),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLanguageSelector(Dimension dimension, double scale) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Select Language",
          style: TextStyle(
            fontFamily: Dimension.fontFamily,
            fontSize: dimension.t16,
            fontWeight: FontWeight.w700,
            color: AppColors.textPrimary,
          ),
        ),
        SizedBox(height: 12 * scale),
        LanguageChipSelector(
          languages: languages,
          selectedLanguage: selectedLanguage,
          onChanged: (value) => setState(() => selectedLanguage = value),
        ),
      ],
    );
  }
}
