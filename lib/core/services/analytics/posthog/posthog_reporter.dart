import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:posthog_flutter/posthog_flutter.dart';
import 'package:zoom_boom/core/config/environment_config.dart';
import 'package:zoom_boom/core/services/analytics/analytics_reporter.dart';

final class PostHogReporter implements AnalyticsReporter {
  final EnvConfig envConfig;

  PostHogReporter(this.envConfig);

  Future<void> setPersonProperties({
    // required String distinctId,
    required Map<String, Object?> properties,
  }) async {
    await _onProduction(onReport: () async {
      final distinctId = await Posthog().getDistinctId();
      final url = Uri.parse('https://us.i.posthog.com/i/v0/e/');
      final body = {
        'api_key': 'phc_wbDIQrbZ7Su5VPq1C8n9M0xPIpAFNf3YYDTyTvvRj3b',
        'event': '\$set',
        'distinct_id': distinctId,
        'properties': {
          '\$set': properties,
        }
      };

      final res = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode(body),
      );

      debugPrint(res.toString());
    });
  }

  Future<void> setAlias(String userId) async {
    await _onProduction(onReport: () async {
      await Posthog().alias(alias: userId);
    });
  }

  @override
  Future<void> clearUser() async => await _onProduction(onReport: () async {
        await Posthog().reset();
      });

  @override
  Future<void> introduceUser({required AnalyticsUser user}) async =>
      await _onProduction(onReport: () async {
        await Posthog().identify(
          userId: user.id,
          userProperties: user.properties,
        );
      });

  @override
  Future<void> logEvent({required AnalyticsEvent event}) async =>
      await _onProduction(onReport: () async {
        final properties = <String, Object>{};
        for (final param in event.parameters) {
          properties[param.name] = param.value;
        }
        await Posthog().capture(eventName: event.name, properties: properties);
      });

  Future<void> _onProduction({required Future<void> Function() onReport}) async {
    if (kDebugMode || envConfig.flavor == AppFlavors.dev) {
      return;
    }
    return await onReport();
  }

  @override
  Future<String?> getUserId() async {
    return await Posthog().getDistinctId();
  }
}
