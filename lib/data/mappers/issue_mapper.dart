import 'package:codereview/data/models/issue_model.dart';
import 'package:codereview/domain/entities/issue_entity.dart';

class IssueMapper{

  static IssueEntity toEntity(IssueModel model){
    return IssueEntity(
      id: model.id,
      line: model.line,
      severity: model.severity,
      category: model.category,
      title: model.title,
      explanation: model.explanation,
      suggestedFix: model.suggestedFix,
    );
  }

  static IssueModel toModel(IssueEntity entity){
    return IssueModel(
      id: entity.id,
      line: entity.line,
      severity: entity.severity,
      category: entity.category,
      title: entity.title,
      explanation: entity.explanation,
      suggestedFix: entity.suggestedFix,
    );
  }

}