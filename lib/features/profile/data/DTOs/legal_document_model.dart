class LegalDocumentModel {
  final String title;
  final String lastUpdated;
  final List<LegalSection> sections;

  LegalDocumentModel({
    required this.title,
    required this.lastUpdated,
    required this.sections,
  });

  factory LegalDocumentModel.fromJson(Map<String, dynamic> json) {
    return LegalDocumentModel(
      title: json['title'] as String,
      lastUpdated: json['lastUpdated'] as String,
      sections: (json['sections'] as List<dynamic>)
          .map((section) => LegalSection.fromJson(section as Map<String, dynamic>))
          .toList(),
    );
  }
}

class LegalSection {
  final String heading;
  final String content;

  LegalSection({
    required this.heading,
    required this.content,
  });

  factory LegalSection.fromJson(Map<String, dynamic> json) {
    return LegalSection(
      heading: json['heading'] as String,
      content: json['content'] as String,
    );
  }
}
