import 'package:codereview/data/models/issue_model.dart';
import 'package:codereview/data/models/summary.dart';

class CodeReviewModel{
  final SummaryModel summary;
  final List<IssueModel> issues;
  final int codeLength;
  final String codeLanguage;
  final List<String> suggestion;
  final int issuesFound;
  final DateTime created_at;
  final String raw_code;
  final String user_id;
  final String improved_code;

  CodeReviewModel({
    required this.summary,
    required this.issues,
    required this.codeLength,
    required this.codeLanguage,
    required this.suggestion,
    required this.issuesFound,
    required this.created_at,
    required this.raw_code,
    required this.user_id,
    required this.improved_code,
  });

  factory CodeReviewModel.fromJson(Map<String, dynamic> json) {
    return CodeReviewModel(
      summary: SummaryModel.fromJson(json['summary'] ?? {}),
      issues: (json['issues'] as List? ?? [])
          .map((e) => IssueModel.fromJson(e))
          .toList(),
      codeLength: (json['codeLength'] as int?) ?? (json['code_length'] as int?) ?? 0,
      codeLanguage: json['codeLanguage'] ?? '',
      suggestion: List<String>.from(json['suggestions'] ?? []),
      issuesFound: (json['issuesFound'] as int?)
          ?? (json['issues_found'] as int?)
          ?? (json['issues'] as List?)?.length
          ?? 0,
      created_at: DateTime.tryParse(json['created_at'] ?? '') ?? DateTime.now(),
      raw_code: json['raw_code'] ?? '',
      user_id: json['user_id'] ?? '',
      improved_code: json['improved_code'] ?? '',
    );
  }

}