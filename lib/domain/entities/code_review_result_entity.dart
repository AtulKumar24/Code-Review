import 'package:codereview/data/models/summary.dart';
import 'package:codereview/domain/entities/issue_entity.dart';
import 'package:codereview/domain/entities/summary_entity.dart';

class CodeReviewEntity{
  final SummaryEntity summary;
  final List<IssueEntity> issues;
  final int codeLength;
  final String codeLanguage;
  final List<String> suggestion;
  final int issuesFound;
  final DateTime created_at;
  final String raw_code;
  final String user_id;
  final String improved_code;

  CodeReviewEntity({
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
}