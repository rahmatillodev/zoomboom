class ContentImprovementsEntity {
  final String id;
  final String contentId;
  final String createdAt;
  final String key;
  final String value;

  ContentImprovementsEntity({
    required this.id,
    required this.contentId,
    required this.createdAt,
    required this.key,
    required this.value,
  });

  static ContentImprovementsEntity empty = ContentImprovementsEntity(
    id: '',
    contentId: '',
    key: '',
    value: '',
    createdAt: '',
  );

  @override
  String toString() {
    return 'ContentImprovementsEntity(id: $id, contentId: $contentId, key: $key, value: $value, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is ContentImprovementsEntity &&
        other.id == id &&
        other.contentId == contentId &&
        other.key == key &&
        other.value == value &&
        other.createdAt == createdAt;
  }

  @override
  int get hashCode {
    return id.hashCode ^ contentId.hashCode ^ key.hashCode ^ value.hashCode ^ createdAt.hashCode;
  }
}
