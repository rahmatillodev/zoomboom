import 'package:purchases_flutter/purchases_flutter.dart';

/// Abstract interface class for IAP handling.
abstract interface class IAPHandler {
  /// Gets the current subscription.
  Future<EntitlementInfo?> getCurrentSubscription();

  /// Initializes IAP.
  Future<void> initializeIAP();

  /// Checks if IAP is configured.
  Future<bool> isConfigured();

  /// Checks if the user is anonymous.
  Future<bool> isAnonymousUser();

  /// Logs in the user.
  Future<void> logIn({
    required String userId,
    required String email,
    required String displayName,
  });

  /// Gets available products.
  Future<List<StoreProduct>> getAvailableProducts({
    required List<String> productIdentifiers,
  });

  /// Purchases a product.
  Future<CustomerInfo> purchaseProduct({
    required StoreProduct product,
  });

  /// Sets attribution data.
  Future<void> setAttributionData({
    required String appsflyerId,
    required String posthogId,
  });
}

/// Implementation of [IAPHandler].
final class IAPHandlerImpl implements IAPHandler {
  @override
  Future<void> initializeIAP() async {
    await Purchases.configure(
      PurchasesConfiguration('appl_uXNguocsNzqDznxqzbqnuMOBBQo'),
    );
  }

  @override
  Future<bool> isConfigured() async => await Purchases.isConfigured;

  @override
  Future<List<StoreProduct>> getAvailableProducts({
    required List<String> productIdentifiers,
  }) async {
    return await Purchases.getProducts(
      productIdentifiers,
    );
  }

  @override
  Future<bool> isAnonymousUser() async => await Purchases.isAnonymous;

  @override
  Future<void> logIn({
    required String userId,
    required String email,
    required String displayName,
  }) async {
    try {
      await Purchases.logIn(userId);
      await Purchases.setEmail(email);
      await Purchases.setDisplayName(displayName);
      await Purchases.collectDeviceIdentifiers();
    } catch (e) {
      return;
    }
  }

  @override
  Future<CustomerInfo> purchaseProduct({required StoreProduct product}) async {
    try {
      final result = await Purchases.purchaseStoreProduct(product);
      return result;
    } catch (e) {
      rethrow;
    }
  }

  @override
  Future<EntitlementInfo?> getCurrentSubscription() async {
    final result = await Purchases.getCustomerInfo();
    final entitlementInfos = result.entitlements.active;

    if (entitlementInfos.isNotEmpty) {
      final entitlementInfo = entitlementInfos.values.firstWhere(
        (entitlement) => entitlement.isActive,
      );

      return entitlementInfo;
    } else {
      return null;
    }
  }

  @override
  Future<void> setAttributionData({
    required String appsflyerId,
    required String posthogId,
  }) async {
    await Purchases.setAppsflyerID(appsflyerId);
    await Purchases.setAttributes({
      '\$posthogUserId': posthogId, 
    });
  }
}
