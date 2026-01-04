import 'package:flutter/material.dart';
import 'package:codereview/widgets/components/glass_container.dart';
import 'package:codereview/core/utils/appcolors.dart';
import 'package:codereview/core/utils/appconstants.dart';
import 'package:codereview/core/utils/dimension.dart';

class LanguageChipSelector extends StatelessWidget {
  final List<String> languages;
  final String selectedLanguage;
  final ValueChanged<String> onChanged;

  const LanguageChipSelector({
    super.key,
    required this.languages,
    required this.selectedLanguage,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final dimension = Dimension(context);
    final scale = dimension.scale;

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: languages.map((language) {
          final isSelected = language == selectedLanguage;
          return Padding(
            padding: EdgeInsets.only(right: 8 * scale),
            child: _LanguageChip(
              label: language,
              isSelected: isSelected,
              onTap: () => onChanged(language),
              scale: scale,
              dimension: dimension,
            ),
          );
        }).toList(),
      ),
    );
  }
}

class _LanguageChip extends StatefulWidget {
  final String label;
  final bool isSelected;
  final VoidCallback onTap;
  final double scale;
  final Dimension dimension;

  const _LanguageChip({
    required this.label,
    required this.isSelected,
    required this.onTap,
    required this.scale,
    required this.dimension,
  });

  @override
  State<_LanguageChip> createState() => _LanguageChipState();
}

class _LanguageChipState extends State<_LanguageChip> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) {
        setState(() => _isPressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _isPressed = false),
      child: AnimatedScale(
        scale: _isPressed ? 0.95 : 1.0,
        duration: AppConstants.animationFast,
        curve: AppConstants.animationCurve,
        child: AnimatedContainer(
          duration: AppConstants.animationMedium,
          curve: AppConstants.animationCurve,
          padding: EdgeInsets.symmetric(
            horizontal: 20 * widget.scale,
            vertical: 12 * widget.scale,
          ),
          decoration: BoxDecoration(
            gradient: widget.isSelected ? AppColors.primaryGradient : null,
            color: widget.isSelected ? null : Colors.transparent,
            borderRadius: BorderRadius.circular(AppConstants.radiusSM),
            border: Border.all(
              color: widget.isSelected
                  ? Colors.transparent
                  : AppColors.glassBorder,
              width: AppConstants.glassBorderWidth,
            ),
            boxShadow: widget.isSelected ? AppColors.cardShadow : null,
          ),
          child: widget.isSelected
              ? Container(
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.circular(AppConstants.radiusSM),
                  ),
                  padding: EdgeInsets.symmetric(
                    horizontal: 20 * widget.scale,
                    vertical: 12 * widget.scale,
                  ),
                  child: Text(
                    widget.label,
                    style: TextStyle(
                      fontFamily: Dimension.fontFamily,
                      fontSize: widget.dimension.t14,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                )
              : GlassContainer(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20 * widget.scale,
                    vertical: 12 * widget.scale,
                  ),
                  borderRadius: AppConstants.radiusSM,
                  child: Text(
                    widget.label,
                    style: TextStyle(
                      fontFamily: Dimension.fontFamily,
                      fontSize: widget.dimension.t14,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textPrimary,
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}
