import 'package:json_annotation/json_annotation.dart';

part 'profile_response_dto.g.dart';

@JsonSerializable()
class IAPDto {
  @JsonKey(name: 'id')
  final String id;
  @JsonKey(name: 'created_at')
  final String createdAt;
  @JsonKey(name: 'apple_product_id')
  final String appleProductId;
  @JsonKey(name: 'report_count')
  final int reportCount;
  @JsonKey(name: 'discount_percentage')
  final int discountPercentage;

  IAPDto({
    required this.id,
    required this.createdAt,
    required this.appleProductId,
    required this.reportCount,
    required this.discountPercentage,
  });

  factory IAPDto.fromJson(Map<String, dynamic> json) => _$IAPDtoFromJson(json);

  static List<IAPDto> fromJsonList(List<dynamic> json) =>
      json.map((e) => IAPDto.fromJson(e as Map<String, dynamic>)).toList();

  Map<String, dynamic> toJson() => _$IAPDtoToJson(this);
}
