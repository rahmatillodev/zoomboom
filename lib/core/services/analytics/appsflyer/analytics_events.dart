import 'package:zoom_boom/core/services/analytics/analytics_reporter.dart';

final class PurchaseEvent extends AnalyticsEvent {
  PurchaseEvent(String tier, String price, String currency)
      : super(
          'af_purchase',
          parameters: {
            StringAnalyticsParameter('tier', tier),
            StringAnalyticsParameter('price', price),
            StringAnalyticsParameter('currency', currency),
          },
        );
}

final class InitiatedTrialEvent extends AnalyticsEvent {
  InitiatedTrialEvent(String tier)
      : super(
          'af_initiated_trial',
          parameters: {
            StringAnalyticsParameter('tier', tier),
          },
        );
}
