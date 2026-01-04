import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:codereview/core/utils/appcolors.dart';
import 'package:codereview/core/utils/appconstants.dart';

class GlassContainer extends StatelessWidget {
  final Widget child;
  final double? width;
  final double? height;
  final EdgeInsetsGeometry? padding;
  final EdgeInsetsGeometry? margin;
  final double? borderRadius;
  final double? blur;
  final Color? backgroundColor;
  final Gradient? gradient;
  final Border? border;
  final List<BoxShadow>? boxShadow;

  const GlassContainer({
    super.key,
    required this.child,
    this.width,
    this.height,
    this.padding,
    this.margin,
    this.borderRadius,
    this.blur,
    this.backgroundColor,
    this.gradient,
    this.border,
    this.boxShadow,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      margin: margin,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius ?? AppConstants.radiusMD),
        child: BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: blur ?? AppConstants.glassBlur,
            sigmaY: blur ?? AppConstants.glassBlur,
          ),
          child: Container(
            padding: padding,
            decoration: BoxDecoration(
              gradient: gradient ?? AppColors.glassGradient,
              color: backgroundColor,
              borderRadius: BorderRadius.circular(borderRadius ?? AppConstants.radiusMD),
              border: border ?? Border.all(
                color: AppColors.glassBorder,
                width: AppConstants.glassBorderWidth,
              ),
              boxShadow: boxShadow ?? AppColors.glassmorphShadow,
            ),
            child: child,
          ),
        ),
      ),
    );
  }
}
