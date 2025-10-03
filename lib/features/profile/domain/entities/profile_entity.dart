import 'package:purchases_flutter/purchases_flutter.dart';

class IAPEntity {
  final String id;
  final String createdAt;
  final String appleProductId;
  final int reportCount;
  final int discountPercentage;
  final double price;
  final double singleItemPrice;
  final double originalPrice;
  final StoreProduct? storeProduct;

  IAPEntity({
    required this.id,
    required this.createdAt,
    required this.appleProductId,
    required this.reportCount,
    required this.discountPercentage,
    required this.price,
    required this.singleItemPrice,
    required this.originalPrice,
    this.storeProduct,
  });

  static IAPEntity empty = IAPEntity(
    id: '',
    createdAt: '',
    appleProductId: '',
    reportCount: 0,
    discountPercentage: 0,
    price: 0,
    singleItemPrice: 0,
    originalPrice: 0,
  );

  @override
  String toString() {
    return 'IAPEntity(id: $id, createdAt: $createdAt, appleProductId: $appleProductId, reportCount: $reportCount, discountPercentage: $discountPercentage, price: $price, singleItemPrice: $singleItemPrice, originalPrice: $originalPrice, storeProduct: $storeProduct)';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;

    return other is IAPEntity &&
        other.id == id &&
        other.createdAt == createdAt &&
        other.appleProductId == appleProductId &&
        other.reportCount == reportCount &&
        other.discountPercentage == discountPercentage &&
        other.price == price &&
        other.singleItemPrice == singleItemPrice &&
        other.originalPrice == originalPrice &&
        other.storeProduct == storeProduct;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        createdAt.hashCode ^
        appleProductId.hashCode ^
        reportCount.hashCode ^
        discountPercentage.hashCode ^
        price.hashCode ^
        singleItemPrice.hashCode ^
        originalPrice.hashCode ^
        storeProduct.hashCode;
  }
}
