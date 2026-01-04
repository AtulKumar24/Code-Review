import 'package:codereview/data/mappers/issue_mapper.dart';
import 'package:codereview/data/mappers/summary_mapper.dart';
import 'package:codereview/data/models/code_review_result_model.dart';
import 'package:codereview/domain/entities/code_review_result_entity.dart';

class CodeReviewMapper{

  static CodeReviewEntity toEntity(CodeReviewModel model){
    return CodeReviewEntity(
      summary: SummaryMapper.toSummaryEntity(model.summary),
      issues: model.issues.map(IssueMapper.toEntity).toList(),
      codeLength: model.codeLength,
      codeLanguage: model.codeLanguage,
      suggestion: model.suggestion,
      issuesFound: model.issuesFound,
      created_at: model.created_at,
      raw_code: model.raw_code,
      user_id: model.user_id,
      improved_code: model.improved_code,
    );
  }

}