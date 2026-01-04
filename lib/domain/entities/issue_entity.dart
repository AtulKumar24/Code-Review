class IssueEntity{
  final String id;
  final String line;
  final String severity;
  final String category;
  final String title;
  final String explanation;
  final String suggestedFix;

  IssueEntity({
    required this.id,
    required this.line,
    required this.severity,
    required this.category,
    required this.title,
    required this.explanation,
    required this.suggestedFix,
  });



  IssueEntity copyWith({
    String? id,
    String? line,
    String? severity,
    String? category,
    String? title,
    String? explanation,
    String? suggestedFix,
  }) {
    return IssueEntity(
      id: id ?? this.id,
      line: line ?? this.line,
      severity: severity ?? this.severity,
      category: category ?? this.category,
      title: title ?? this.title,
      explanation: explanation ?? this.explanation,
      suggestedFix: suggestedFix ?? this.suggestedFix,
    );
  }

  @override
  bool operator == (Object other){
    if(identical(this, other)) return true;
    return other is IssueEntity &&
      other.id == id &&
      other.line == line &&
      other.severity == severity &&
      other.category == category &&
      other.title == title &&
      other.explanation == explanation &&
      other.suggestedFix == suggestedFix;
  }

  @override
  int get hashCode => id.hashCode ^ line.hashCode ^ severity.hashCode ^ category.hashCode ^ title.hashCode ^ explanation.hashCode ^ suggestedFix.hashCode;

}