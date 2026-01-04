import 'package:flutter/material.dart';
import 'package:codereview/core/utils/appcolors.dart';
import 'package:codereview/core/utils/appconstants.dart';
import 'package:codereview/core/utils/dimension.dart';

class GradientButton extends StatefulWidget {
  final String label;
  final IconData? icon;
  final VoidCallback? onPressed;
  final bool isLoading;
  final Gradient? gradient;
  final double? height;
  final double? borderRadius;
  final bool enabled;

  const GradientButton({
    super.key,
    required this.label,
    this.icon,
    this.onPressed,
    this.isLoading = false,
    this.gradient,
    this.height,
    this.borderRadius,
    this.enabled = true,
  });

  @override
  State<GradientButton> createState() => _GradientButtonState();
}

class _GradientButtonState extends State<GradientButton> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final dimension = Dimension(context);
    final scale = dimension.scale;
    final isDisabled = !widget.enabled || widget.isLoading || widget.onPressed == null;

    return GestureDetector(
      onTapDown: isDisabled ? null : (_) => setState(() => _isPressed = true),
      onTapUp: isDisabled ? null : (_) => setState(() => _isPressed = false),
      onTapCancel: isDisabled ? null : () => setState(() => _isPressed = false),
      onTap: isDisabled ? null : widget.onPressed,
      child: AnimatedScale(
        scale: _isPressed ? 0.95 : 1.0,
        duration: AppConstants.animationFast,
        curve: AppConstants.animationCurve,
        child: AnimatedOpacity(
          opacity: isDisabled ? 0.6 : 1.0,
          duration: AppConstants.animationFast,
          child: Container(
            height: widget.height ?? (AppConstants.buttonHeightLG * scale),
            decoration: BoxDecoration(
              gradient: widget.gradient ?? AppColors.primaryGradient,
              borderRadius: BorderRadius.circular(
                widget.borderRadius ?? AppConstants.radiusLG,
              ),
              boxShadow: AppColors.cardShadow,
            ),
            child: Material(
              color: Colors.transparent,
              child: Center(
                child: widget.isLoading
                    ? SizedBox(
                        width: 24 * scale,
                        height: 24 * scale,
                        child: const CircularProgressIndicator(
                          valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
                          strokeWidth: 2.5,
                        ),
                      )
                    : Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          if (widget.icon != null) ...[
                            Icon(
                              widget.icon,
                              color: Colors.white,
                              size: AppConstants.iconMD * scale,
                            ),
                            SizedBox(width: 12 * scale),
                          ],
                          Text(
                            widget.label,
                            style: TextStyle(
                              fontFamily: Dimension.fontFamily,
                              fontSize: dimension.t18,
                              fontWeight: FontWeight.w700,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
