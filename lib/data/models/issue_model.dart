class IssueModel{
  final String id;
  final String line;
  final String severity;
  final String category;
  final String title;
  final String explanation;
  final String suggestedFix;

  IssueModel({
   required this.id,
   required this.line,
   required this.severity,
   required this.category,
   required this.title,
   required this.explanation,
   required this.suggestedFix,
  });

  factory IssueModel.fromJson(Map<String, dynamic> json) {
    return IssueModel(
      id: json['id'] ?? '',
      line: (json['line'] ?? 0).toString(),
      severity: json['severity'] ?? 'info',
      category: json['category'] ?? 'other',
      title: json['title'] ?? '',
      explanation: json['explanation'] ?? '',
      suggestedFix: json['suggestedFix'] ?? '',
    );
  }

}