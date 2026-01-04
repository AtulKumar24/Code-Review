import 'package:flutter/material.dart';
import 'package:codereview/widgets/components/glass_card.dart';
import 'package:codereview/core/utils/appconstants.dart';
import 'package:codereview/core/utils/dimension.dart';

class AnimatedStatsCard extends StatefulWidget {
  final String label;
  final String value;
  final IconData icon;
  final Gradient gradient;
  final Duration delay;

  const AnimatedStatsCard({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    required this.gradient,
    this.delay = Duration.zero,
  });

  @override
  State<AnimatedStatsCard> createState() => _AnimatedStatsCardState();
}

class _AnimatedStatsCardState extends State<AnimatedStatsCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _slideAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: AppConstants.animationMedium,
      vsync: this,
    );

    _slideAnimation = Tween<double>(
      begin: 30.0,
      end: 0.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: AppConstants.animationCurve,
    ));

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(
      parent: _controller,
      curve: AppConstants.animationCurve,
    ));

    // Start animation with delay
    Future.delayed(widget.delay, () {
      if (mounted) {
        _controller.forward();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dimension = Dimension(context);
    final scale = dimension.scale;

    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Opacity(
          opacity: _fadeAnimation.value,
          child: Transform.translate(
            offset: Offset(0, _slideAnimation.value),
            child: child,
          ),
        );
      },
      child: GlassCard(
        padding: EdgeInsets.all(16 * scale),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            // Icon with Gradient Background
            Container(
              padding: EdgeInsets.all(12 * scale),
              decoration: BoxDecoration(
                gradient: widget.gradient,
                borderRadius: BorderRadius.circular(AppConstants.radiusSM),
              ),
              child: Icon(
                widget.icon,
                color: Colors.white,
                size: AppConstants.iconMD * scale,
              ),
            ),

            SizedBox(height: 12 * scale),

            // Value with Animation
            TweenAnimationBuilder<int>(
              tween: IntTween(begin: 0, end: int.tryParse(widget.value) ?? 0),
              duration: const Duration(milliseconds: 800),
              builder: (context, value, child) {
                return Text(
                  value.toString(),
                  style: TextStyle(
                    fontFamily: Dimension.fontFamily,
                    fontSize: dimension.t24,
                    fontWeight: FontWeight.w800,
                    color: const Color(0xFF1A1D1E),
                  ),
                );
              },
            ),

            SizedBox(height: 4 * scale),

            // Label
            Text(
              widget.label,
              style: TextStyle(
                fontFamily: Dimension.fontFamily,
                fontSize: dimension.t12,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF8391A1),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
