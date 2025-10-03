class ContentAnalyticsEntity {
  final String id;
  final String contentId;
  final String createdAt;
  final String key;
  final String value;
  final String valueType;

  ContentAnalyticsEntity({
    required this.id,
    required this.contentId,
    required this.createdAt,
    required this.key,
    required this.value,
    required this.valueType,
  });

  static ContentAnalyticsEntity empty = ContentAnalyticsEntity(
    id: '',
    contentId: '',
    key: '',
    value: '',
    valueType: '',
    createdAt: '',
  );

  @override
  String toString() {
    return 'ContentAnalyticsEntity(id: $id, contentId: $contentId, key: $key, value: $value, valueType: $valueType, createdAt: $createdAt)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is ContentAnalyticsEntity &&
        other.id == id &&
        other.contentId == contentId &&
        other.key == key &&
        other.value == value &&
        other.valueType == valueType &&
        other.createdAt == createdAt;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        contentId.hashCode ^
        key.hashCode ^
        value.hashCode ^
        valueType.hashCode ^
        createdAt.hashCode;
  }
}
