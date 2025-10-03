
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:purchases_flutter/purchases_flutter.dart';
import 'package:purchases_ui_flutter/purchases_ui_flutter.dart';
import 'package:zoom_boom/core/navigation/routes.dart';
import 'package:zoom_boom/core/services/analytics/posthog/analytics_events.dart';
import 'package:zoom_boom/core/services/analytics/posthog/posthog_reporter.dart';
import 'package:zoom_boom/features/app/app_runner/pages/dependencies_scope.dart';
import 'package:zoom_boom/features/auth/presentation/bloc/auth/auth_bloc.dart';
import 'package:zoom_boom/features/profile/presentation/bloc/profile_bloc.dart';

class OnbordingPaywallPage extends StatefulWidget {
  final bool isFromLogin;
  const OnbordingPaywallPage({required this.isFromLogin, super.key});

  @override
  State<OnbordingPaywallPage> createState() => _OnbordingPaywallPageState();
}

class _OnbordingPaywallPageState extends State<OnbordingPaywallPage> {
  Offering? currentOffering;
  bool isLoading = true;
  String? errorMessage;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      //  context.read<AuthBloc>().add(const AuthEvent.setUserStatus(isNewUser: true));
    });

    _loadCurrentOffering();
  }

  Future<void> _loadCurrentOffering() async {
    try {
      final offerings = await Purchases.getOfferings();
      if (!mounted) return;
      if (offerings.current != null && offerings.current!.availablePackages.isNotEmpty) {
        final current = offerings.current;
        final mixpanel = DependenciesScope.of(context).analyticsReporter;
        if (current != null) {
          if (widget.isFromLogin) {
            await mixpanel.logEvent(event: const ViewPaywallFromProfile());
          } else {
            await mixpanel.logEvent(event: OnboardingPaywallViewed(type: current.identifier));
          }
        }

        // if (current != null) {
        //   debugPrint('Offering name: $');
        //   debugPrint('Description: ${current.serverDescription}');
        //   debugPrint(
        //       'Available packages: ${current.availablePackages.map((p) => p.identifier).toList()}');
        // }
        setState(() {
          currentOffering = offerings.current;
          debugPrint('Current offering: ${currentOffering?.identifier}');
          debugPrint('Current offering: ${currentOffering?.serverDescription}');
          debugPrint(
              'Current offering: ${currentOffering?.availablePackages.map((p) => p.identifier).toList()}');

          isLoading = false;
        });
      } else {
        setState(() {
          isLoading = false;
          errorMessage = 'No offerings available.';
        });
      }
    } catch (e) {
      if (!mounted) return;
      setState(() {
        isLoading = false;
        errorMessage = 'Error loading offerings: $e';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (errorMessage != null) {
      return Scaffold(
        body: Center(child: Text(errorMessage!)),
      );
    }

    final offering = currentOffering!;

    return PopScope(
      canPop: widget.isFromLogin,
      child: Scaffold(
        body: PaywallView(
          offering: offering,
          displayCloseButton: widget.isFromLogin,
          onDismiss: widget.isFromLogin
              ? () {
                  context.popRoute<void>();
                }
              : null,
          onPurchaseCompleted: (CustomerInfo customerInfo, StoreTransaction txn) async {
            debugPrint('Purchase completed: ${customerInfo.entitlements.active}');
            final mixpanel = DependenciesScope.of(context).analyticsReporter as PostHogReporter;

            final entitlementInfos = customerInfo.entitlements.active;
            if (entitlementInfos.isNotEmpty) {
              final entitlementInfo = entitlementInfos.values.firstWhere(
                (entitlement) => entitlement.isActive,
              );
              await mixpanel.logEvent(
                  event: PurchaseProductResult(entitlementInfo.productIdentifier));

              await mixpanel.setPersonProperties(properties: {
                'product_id': entitlementInfo.productIdentifier,
              });

              if (widget.isFromLogin) {
                if (!context.mounted) return;
                context.read<ProfileBloc>().add(const ProfileEvent.getCurrentSubscription());

                await context.pushAndRemoveUntilRoute<void>(AppRoutes.mainPage(context));
              } else {
                if (!context.mounted) return;
                context.read<ProfileBloc>().add(const ProfileEvent.getCurrentSubscription());
                context.read<AuthBloc>().add(
                      const AuthEvent.setUserStatus(isNewUser: false),
                    );
                await context.pushRoute(AppRoutes.loginPage(context));
              }
            }
          },
          onPurchaseError: (PurchasesError error) async {
            debugPrint('Purchase error: $error');
            final analytics = DependenciesScope.of(context).analyticsReporter;
            await analytics.logEvent(event: PurchaseFailed(error.message));
            if (!context.mounted) return;
            context.popRoute<void>();
          },
        ),
      ),
    );
  }
}
//  {pro: EntitlementInfo(identifier: pro, isActive: true, willRenew: true, latestPurchaseDate: 2025-09-16T10:00:55Z, 
//originalPurchaseDate: 2025-09-09T09:25:19Z, productIdentifier: pro.version.yearly.29.99.trial, isSandbox: true, 
//ownershipType: OwnershipType.purchased, store: Store.appStore, periodType: PeriodType.normal, 
//expirationDate: 2025-09-16T11:00:55Z, unsubscribeDetectedAt: null, billingIssueDetectedAt: null, 
//productPlanIdentifier: null, verification: VerificationResult.notRequested)}
