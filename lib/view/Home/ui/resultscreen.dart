import 'dart:ui';
import 'package:clipboard/clipboard.dart';
import 'package:codereview/domain/entities/code_review_result_entity.dart';
import 'package:codereview/view/Home/bloc/code_bloc.dart';
import 'package:codereview/view/Home/bloc/code_event.dart';
import 'package:codereview/view/Home/bloc/code_state.dart';
import 'package:codereview/widgets/components/animated_stats_card.dart';
import 'package:codereview/widgets/components/code_display_widget.dart';
import 'package:codereview/widgets/components/glass_card.dart';
import 'package:codereview/widgets/components/glass_container.dart';
import 'package:codereview/widgets/components/issue_card.dart';
import 'package:codereview/core/utils/appcolors.dart';
import 'package:codereview/core/utils/appconstants.dart';
import 'package:codereview/core/utils/dimension.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lottie/lottie.dart';

class ResultScreen extends StatelessWidget {
  final CodeReviewEntity review;

  const ResultScreen({super.key, required this.review});

  @override
  Widget build(BuildContext context) {
    final dimension = Dimension(context);
    final scale = dimension.scale;

    return BlocBuilder<CodeBloc, CodeState>(
      builder: (context, state) {
        if (state is CodeLoading) {
          return Scaffold(
            backgroundColor: Colors.white,
            body: Center(
              child: Lottie.asset(
                'assets/loaders/loader.json',
                width: 150 * scale,
                height: 150 * scale,
                fit: BoxFit.contain,
              ),
            ),
          );
        }

        // 2. Error State
        if (state is CodeError) {
          return _buildErrorState(context, state.message, scale);
        }

        // 3. Success Logic: Use the new result from state if available, else use constructor data
        final currentReview = (state is CodeSuccess) ? state.result : review;

        return Scaffold(
          body: Stack(
            children: [
              // Background Layer
              Container(decoration: const BoxDecoration(gradient: AppColors.backgroundGradient)),

              // Decorative Blobs
              Positioned(top: -100 * scale, left: -80 * scale, child: _buildDecorativeCircle(scale, 220)),
              Positioned(bottom: -60 * scale, right: -70 * scale, child: _buildDecorativeCircle(scale, 180)),

              // Content Layer
              SafeArea(
                child: RefreshIndicator(
                  onRefresh: () async {
                    context.read<CodeBloc>().add(
                      CodeReview(currentReview.raw_code, currentReview.codeLanguage),
                    );
                  },
                  color: AppColors.primary,
                  child: CustomScrollView(
                    physics: const BouncingScrollPhysics(),
                    slivers: [
                      _buildAppBar(dimension, scale, context),
                      _buildSummarySection(dimension, scale, currentReview),
                      _buildIssuesSection(dimension, scale, currentReview),
                      _buildImprovedCodeSection(dimension, scale, context, currentReview),
                      if (currentReview.suggestion.isNotEmpty)
                        _buildSuggestionsSection(dimension, scale, currentReview),
                      SliverToBoxAdapter(child: SizedBox(height: 40 * scale)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  // --- Helper Widgets ---

  Widget _buildErrorState(BuildContext context, String message, double scale) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.cloud_off_rounded, size: 80, color: Colors.redAccent),
              const SizedBox(height: 16),
              Text("Analysis Failed", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(message, textAlign: TextAlign.center, style: TextStyle(color: Colors.grey[600])),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Go Back"),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDecorativeCircle(double scale, double size) {
    return GlassContainer(
      width: size * scale,
      height: size * scale,
      borderRadius: (size / 2) * scale,
      gradient: AppColors.glassGradient,
      child: const SizedBox(),
    );
  }

  Widget _buildAppBar(Dimension dimension, double scale, BuildContext context) {
    return SliverAppBar(
      expandedHeight: 120 * scale,
      pinned: true,
      backgroundColor: Colors.transparent,
      elevation: 0,
      leading: Center(
        child: GlassContainer(
          width: 40 * scale,
          height: 40 * scale,
          borderRadius: AppConstants.radiusSM,
          child: IconButton(
            icon: Icon(Icons.arrow_back_rounded, color: AppColors.textPrimary, size: 20 * scale),
            onPressed: () => Navigator.pop(context),
          ),
        ),
      ),
      flexibleSpace: ClipRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: FlexibleSpaceBar(
            titlePadding: EdgeInsets.only(left: 60 * scale, bottom: 16 * scale),
            title: Text(
              "Review Results",
              style: TextStyle(
                fontFamily: Dimension.fontFamily,
                fontSize: dimension.t20,
                fontWeight: FontWeight.w800,
                color: AppColors.textPrimary,
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSummarySection(Dimension dimension, double scale, CodeReviewEntity data) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.all(20 * scale),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Summary", style: TextStyle(fontSize: dimension.t24, fontWeight: FontWeight.w800)),
            SizedBox(height: 16 * scale),
            Row(children: [
              Expanded(child: AnimatedStatsCard(label: "Issues", value: data.issuesFound.toString(), icon: Icons.bug_report, gradient: AppColors.errorGradient, delay: Duration.zero)),
              SizedBox(width: 12 * scale),
              Expanded(child: AnimatedStatsCard(label: "Critical", value: data.summary.criticalCount.toString(), icon: Icons.gpp_maybe, gradient: AppColors.errorGradient, delay: const Duration(milliseconds: 100))),
            ]),
            SizedBox(height: 12 * scale),
            Row(children: [
              Expanded(child: AnimatedStatsCard(label: "Warnings", value: data.summary.warningCount.toString(), icon: Icons.warning_amber, gradient: AppColors.warningGradient, delay: const Duration(milliseconds: 200))),
              SizedBox(width: 12 * scale),
              Expanded(child: AnimatedStatsCard(label: "Lines", value: data.codeLength.toString(), icon: Icons.data_array, gradient: AppColors.infoGradient, delay: const Duration(milliseconds: 300))),
            ]),
          ],
        ),
      ),
    );
  }

  Widget _buildIssuesSection(Dimension dimension, double scale, CodeReviewEntity data) {
    if (data.issues.isEmpty) return const SliverToBoxAdapter(child: SizedBox.shrink());
    return SliverToBoxAdapter(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20 * scale),
            child: Text("Issues Detected", style: TextStyle(fontSize: dimension.t24, fontWeight: FontWeight.w800)),
          ),
          const SizedBox(height: 16),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: data.issues.length,
            itemBuilder: (context, index) => Padding(
              padding: EdgeInsets.fromLTRB(20 * scale, 0, 20 * scale, 12 * scale),
              child: IssueCard(issue: data.issues[index], index: index),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildImprovedCodeSection(Dimension dimension, double scale, BuildContext context, CodeReviewEntity data) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.all(20 * scale),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text("Improved Code", style: TextStyle(fontSize: dimension.t24, fontWeight: FontWeight.w800)),
                GestureDetector(
                  onTap: () {
                    FlutterClipboard.copy(data.improved_code);
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Copied to clipboard'), behavior: SnackBarBehavior.floating));
                  },
                  child: GlassContainer(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    borderRadius: AppConstants.radiusSM,
                    child: Row(children: [
                      Icon(Icons.copy_rounded, size: 16 * scale, color: AppColors.primary),
                      const SizedBox(width: 4),
                      Text("Copy", style: TextStyle(color: AppColors.primary, fontWeight: FontWeight.bold)),
                    ]),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16 * scale),
            CodeDisplayWidget(code: data.improved_code, language: data.codeLanguage.toLowerCase(), showLineNumbers: true),
          ],
        ),
      ),
    );
  }

  Widget _buildSuggestionsSection(Dimension dimension, double scale, CodeReviewEntity data) {
    return SliverToBoxAdapter(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20 * scale),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Suggestions", style: TextStyle(fontSize: dimension.t24, fontWeight: FontWeight.w800)),
            SizedBox(height: 16 * scale),
            ...data.suggestion.map((s) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: GlassCard(
                padding: const EdgeInsets.all(16),
                child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Icon(Icons.tips_and_updates, color: Colors.amber, size: 24 * scale),
                  const SizedBox(width: 12),
                  Expanded(child: Text(s, style: const TextStyle(height: 1.4))),
                ]),
              ),
            )),
          ],
        ),
      ),
    );
  }
}