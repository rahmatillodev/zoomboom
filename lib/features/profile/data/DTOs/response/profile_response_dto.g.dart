// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_response_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

IAPDto _$IAPDtoFromJson(Map<String, dynamic> json) => IAPDto(
      id: json['id'] as String,
      createdAt: json['created_at'] as String,
      appleProductId: json['apple_product_id'] as String,
      reportCount: (json['report_count'] as num).toInt(),
      discountPercentage: (json['discount_percentage'] as num).toInt(),
    );

Map<String, dynamic> _$IAPDtoToJson(IAPDto instance) => <String, dynamic>{
      'id': instance.id,
      'created_at': instance.createdAt,
      'apple_product_id': instance.appleProductId,
      'report_count': instance.reportCount,
      'discount_percentage': instance.discountPercentage,
    };
