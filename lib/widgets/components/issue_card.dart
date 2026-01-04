import 'package:flutter/material.dart';
import 'package:codereview/domain/entities/issue_entity.dart';
import 'package:codereview/widgets/components/glass_card.dart';
import 'package:codereview/core/utils/appcolors.dart';
import 'package:codereview/core/utils/appconstants.dart';
import 'package:codereview/core/utils/dimension.dart';

class IssueCard extends StatefulWidget {
  final IssueEntity issue;
  final int index;

  const IssueCard({
    super.key,
    required this.issue,
    required this.index,
  });

  @override
  State<IssueCard> createState() => _IssueCardState();
}

class _IssueCardState extends State<IssueCard> {
  bool _isExpanded = false;

  Color _getSeverityColor(String severity) {
    switch (severity.toLowerCase()) {
      case 'critical':
        return AppColors.severityCritical;
      case 'high':
        return AppColors.severityHigh;
      case 'medium':
      case 'warning':
        return AppColors.severityMedium;
      case 'low':
        return AppColors.severityLow;
      default:
        return AppColors.severityInfo;
    }
  }

  IconData _getSeverityIcon(String severity) {
    switch (severity.toLowerCase()) {
      case 'critical':
        return Icons.error_rounded;
      case 'high':
        return Icons.warning_rounded;
      case 'medium':
      case 'warning':
        return Icons.info_rounded;
      case 'low':
        return Icons.check_circle_rounded;
      default:
        return Icons.help_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final dimension = Dimension(context);
    final scale = dimension.scale;
    final severityColor = _getSeverityColor(widget.issue.severity);

    return GlassCard(
      padding: EdgeInsets.all(16 * scale),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Severity Icon
              Container(
                padding: EdgeInsets.all(8 * scale),
                decoration: BoxDecoration(
                  color: severityColor.withOpacity(0.15),
                  borderRadius: BorderRadius.circular(AppConstants.radiusSM),
                ),
                child: Icon(
                  _getSeverityIcon(widget.issue.severity),
                  color: severityColor,
                  size: AppConstants.iconSM * scale,
                ),
              ),

              SizedBox(width: 12 * scale),

              // Title and Tags
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.issue.title,
                      style: TextStyle(
                        fontFamily: Dimension.fontFamily,
                        fontSize: dimension.t16,
                        fontWeight: FontWeight.w700,
                        color: AppColors.textPrimary,
                      ),
                    ),

                    SizedBox(height: 6 * scale),

                    // Tags Row
                    Wrap(
                      spacing: 8 * scale,
                      runSpacing: 4 * scale,
                      children: [
                        // Severity Badge
                        _buildBadge(
                          widget.issue.severity,
                          severityColor,
                          scale,
                          dimension,
                        ),

                        // Category Badge
                        _buildBadge(
                          widget.issue.category,
                          AppColors.info,
                          scale,
                          dimension,
                        ),

                        // Line Number Badge
                        if (widget.issue.line.isNotEmpty)
                          _buildBadge(
                            'Line ${widget.issue.line}',
                            AppColors.textSecondary,
                            scale,
                            dimension,
                          ),
                      ],
                    ),
                  ],
                ),
              ),

              // Expand/Collapse Button
              IconButton(
                onPressed: () => setState(() => _isExpanded = !_isExpanded),
                icon: AnimatedRotation(
                  turns: _isExpanded ? 0.5 : 0,
                  duration: AppConstants.animationFast,
                  child: Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: AppColors.textSecondary,
                    size: AppConstants.iconMD * scale,
                  ),
                ),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints(),
              ),
            ],
          ),

          // Explanation (Expandable)
          AnimatedSize(
            duration: AppConstants.animationMedium,
            curve: AppConstants.animationCurve,
            child: _isExpanded
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 12 * scale),
                      Container(
                        width: double.infinity,
                        height: 1,
                        color: AppColors.border,
                      ),
                      SizedBox(height: 12 * scale),

                      // Explanation
                      Text(
                        widget.issue.explanation,
                        style: TextStyle(
                          fontFamily: Dimension.fontFamily,
                          fontSize: dimension.t14,
                          color: AppColors.textPrimary,
                          height: 1.5,
                        ),
                      ),

                      // Suggested Fix
                      if (widget.issue.suggestedFix.isNotEmpty) ...[
                        SizedBox(height: 12 * scale),
                        Container(
                          padding: EdgeInsets.all(12 * scale),
                          decoration: BoxDecoration(
                            color: AppColors.success.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(AppConstants.radiusSM),
                            border: Border.all(
                              color: AppColors.success.withOpacity(0.3),
                              width: 1,
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.lightbulb_rounded,
                                    color: AppColors.success,
                                    size: AppConstants.iconSM * scale,
                                  ),
                                  SizedBox(width: 6 * scale),
                                  Text(
                                    'Suggested Fix',
                                    style: TextStyle(
                                      fontFamily: Dimension.fontFamily,
                                      fontSize: dimension.t12,
                                      fontWeight: FontWeight.w700,
                                      color: AppColors.success,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 6 * scale),
                              Text(
                                widget.issue.suggestedFix,
                                style: TextStyle(
                                  fontFamily: Dimension.fontFamily,
                                  fontSize: dimension.t14,
                                  color: AppColors.textPrimary,
                                  height: 1.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ],
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }

  Widget _buildBadge(String label, Color color, double scale, Dimension dimension) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 8 * scale,
        vertical: 4 * scale,
      ),
      decoration: BoxDecoration(
        color: color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(AppConstants.radiusXS),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontFamily: Dimension.fontFamily,
          fontSize: dimension.t10,
          fontWeight: FontWeight.w600,
          color: color,
        ),
      ),
    );
  }
}
