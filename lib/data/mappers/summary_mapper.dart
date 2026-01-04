import 'package:codereview/data/models/summary.dart';
import 'package:codereview/domain/entities/summary_entity.dart';

class SummaryMapper{
  static SummaryEntity toSummaryEntity(SummaryModel model){
    return SummaryEntity(
      issueCount: model.issueCount,
      criticalCount: model.criticalCount,
      warningCount: model.warningCount,
    );
  }
}