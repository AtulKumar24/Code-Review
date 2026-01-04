class SummaryModel{
  final int issueCount;
  final int criticalCount;
  final int warningCount;

  SummaryModel(
  {
    required this.issueCount,
    required this.criticalCount,
    required this.warningCount,
    }
  );

  factory SummaryModel.fromJson(Map<String, dynamic> json){
    return SummaryModel(
      issueCount: json['issue_count'] ?? 0,
      criticalCount: json['critical_count'] ?? 0,
      warningCount: json['warning_count'] ?? 0,
    );
  }
}