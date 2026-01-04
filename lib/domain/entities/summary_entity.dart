class SummaryEntity{
  final int issueCount;
  final int criticalCount;
  final int warningCount;

  SummaryEntity(
      {
        required this.issueCount,
        required this.criticalCount,
        required this.warningCount,
      }
      );
}