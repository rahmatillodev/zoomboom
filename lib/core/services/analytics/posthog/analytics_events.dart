import 'package:zoom_boom/core/services/analytics/analytics_reporter.dart';

final class AppOpened extends AnalyticsEvent {
  const AppOpened() : super('app_opened');
}

// written but not tested
final class OnBoardingStarted extends AnalyticsEvent {
  const OnBoardingStarted() : super('onboarding_started');
}

// written but not tested
final class OnBoardingTeaserLetsGo extends AnalyticsEvent {
  const OnBoardingTeaserLetsGo() : super('onboarding_teaser_lets_go');
}

// written but not tested
final class OnBoardingNameSelection extends AnalyticsEvent {
  OnBoardingNameSelection(String name)
      : super(
          'onboarding_name_selection',
          parameters: {StringAnalyticsParameter('name', name)},
        );
}

// written but not tested
final class OnBoardingPlatformSelection extends AnalyticsEvent {
  OnBoardingPlatformSelection(Map<int, String> platforms)
      : super(
          'onboarding_platform_selection',
          parameters: {
            StringAnalyticsParameter('platforms_values', platforms.values.join(',')),
          },
        );
}

// written but not tested
final class OnBoardingContentCreationExperience extends AnalyticsEvent {
  OnBoardingContentCreationExperience(String experience)
      : super(
          'onboarding_content_creation_experience',
          parameters: {
            StringAnalyticsParameter('experience', experience),
          },
        );
}

// written and tested
final class OnBoardingRecentVideoViews extends AnalyticsEvent {
  OnBoardingRecentVideoViews(String views)
      : super(
          'onboarding_recent_video_views',
          parameters: {
            StringAnalyticsParameter('views', views),
          },
        );
}

// written and tested
final class OnBoardingCreatorStruggle extends AnalyticsEvent {
  OnBoardingCreatorStruggle(Map<int, String> struggles)
      : super(
          'onboarding_creator_struggle',
          parameters: {
            StringAnalyticsParameter('struggles_values', struggles.values.join(',')),
          },
        );
}

// written and tested
final class OnBoardingCreatorVideoType extends AnalyticsEvent {
  OnBoardingCreatorVideoType(String videoType)
      : super(
          'onboarding_creator_video_type',
          parameters: {
            StringAnalyticsParameter('video_types_values', videoType),
          },
        );
}

// written and tested
final class OnBoardingGenderSelection extends AnalyticsEvent {
  OnBoardingGenderSelection(String gender)
      : super(
          'onboarding_gender_selection',
          parameters: {
            StringAnalyticsParameter('gender', gender),
          },
        );
}

// written and tested
final class OnBoardingAgeGroupSelection extends AnalyticsEvent {
  OnBoardingAgeGroupSelection(String ageGroup)
      : super(
          'onboarding_age_group_selection',
          parameters: {
            StringAnalyticsParameter('age_group', ageGroup),
          },
        );
}

// written but not tested
final class OnBoardingUserGrowthChartPageVisited extends AnalyticsEvent {
  const OnBoardingUserGrowthChartPageVisited() : super('onboarding_user_growth_chart_page_visited');
}

// written but not tested
final class OnBoardingStrugglesPageVisited extends AnalyticsEvent {
  const OnBoardingStrugglesPageVisited() : super('onboarding_struggles_page_visited');
}

// written but not tested
final class OnBoardingOfferForStrugglesPageVisited extends AnalyticsEvent {
  const OnBoardingOfferForStrugglesPageVisited()
      : super('onboarding_offer_for_struggles_page_visited');
}

// written but not tested
final class OnBoardingHowItWorksPageVisited extends AnalyticsEvent {
  const OnBoardingHowItWorksPageVisited() : super('onboarding_how_it_works_page_visited');
}

// written but not tested
final class OnBoardingAnalyzingProfile extends AnalyticsEvent {
  const OnBoardingAnalyzingProfile() : super('onboarding_analyzing_profile');
}

// written but not tested
final class OnBoardingAnalysysCompletePageVisited extends AnalyticsEvent {
  const OnBoardingAnalysysCompletePageVisited()
      : super('onboarding_analysys_complete_page_visited');
}

// written but not tested
final class OnBoardingHowItHelpsYouGrow extends AnalyticsEvent {
  OnBoardingHowItHelpsYouGrow(String answer)
      : super(
          'onboarding_how_it_helps_you_grow',
          parameters: {
            StringAnalyticsParameter('answer', answer),
          },
        );
}

// written but not tested
final class OnBoardingHowItAnalyzesYourContent extends AnalyticsEvent {
  OnBoardingHowItAnalyzesYourContent(String answer)
      : super(
          'onboarding_how_it_analyzes_your_content',
          parameters: {
            StringAnalyticsParameter('answer', answer),
          },
        );
}

// written but not tested
final class OnBoardingWhatsTheMainGoal extends AnalyticsEvent {
  OnBoardingWhatsTheMainGoal(String answer)
      : super(
          'onboarding_whats_the_main_goal',
          parameters: {
            StringAnalyticsParameter('answer', answer),
          },
        );
}

// written but not tested
final class OnboardingSalesDiscountViewed extends AnalyticsEvent {
  const OnboardingSalesDiscountViewed() : super('onboarding_sales_discount_viewed');
}

// written but not tested
final class OnboardingPaywallViewed extends AnalyticsEvent {
  final String type;
  OnboardingPaywallViewed({required this.type})
      : super(
          'onboarding_paywall_viewed',
          parameters: {
            StringAnalyticsParameter('type', type),
          },
        );
}

// written but not tested
final class OnboardingPaywallTrialViewed extends AnalyticsEvent {
  const OnboardingPaywallTrialViewed() : super('onboarding_paywall_trial_viewed');
}

// written but not tested
final class OnboardingPaywallPurchase extends AnalyticsEvent {
  OnboardingPaywallPurchase(String tier)
      : super(
          'onboarding_paywall_purchase',
          parameters: {
            StringAnalyticsParameter('tier', tier),
          },
        );
}

// written but not tested
final class OnboardingPaywallTrialPurchased extends AnalyticsEvent {
  OnboardingPaywallTrialPurchased(String tier)
      : super(
          'onboarding_paywall_trial_purchased',
          parameters: {StringAnalyticsParameter('tier', tier)},
        );
}

// written but not tested
final class OnboardingSignUpViewed extends AnalyticsEvent {
  const OnboardingSignUpViewed() : super('onboarding_sign_up_viewed');
}

// written but not tested
final class OnBoardingSignUp extends AnalyticsEvent {
  final SignUpMethod method;
  OnBoardingSignUp({required this.method})
      : super(
          'onboarding_sign_up',
          parameters: {
            StringAnalyticsParameter('sign_up_method', method.name),
          },
        );
}

enum SignUpMethod {
  apple,
  google;

  @override
  String toString() {
    return name;
  }
}

// written but not tested
final class HomePageViewed extends AnalyticsEvent {
  const HomePageViewed() : super('home_page_viewed');
}

// written but not tested
final class UploadPageFromHomePageViewed extends AnalyticsEvent {
  const UploadPageFromHomePageViewed() : super('upload_page_from_home_page_viewed');
}

// written but not tested
final class UploadPageFromFloatingButtonViewed extends AnalyticsEvent {
  const UploadPageFromFloatingButtonViewed() : super('upload_page_from_floating_button_viewed');
}

// written but not tested
final class ProfilePageViewed extends AnalyticsEvent {
  const ProfilePageViewed() : super('profile_page_viewed');
}

// written but not tested
final class ProjectDetailFromHomePageViewed extends AnalyticsEvent {
  const ProjectDetailFromHomePageViewed() : super('project_detail_from_home_page_viewed');
}

// final class AccountDeletionActivated extends AnalyticsEvent {
//   const AccountDeletionActivated() : super('account_deletion_activated');
// }
// written but not tested
final class AccountDeletionConfirmed extends AnalyticsEvent {
  const AccountDeletionConfirmed() : super('account_deletion_confirmed');
}

// final class AccountDeletionCancelled extends AnalyticsEvent {
//   const AccountDeletionCancelled() : super('account_deletion_cancelled');
// }

// written but not tested
final class PrivacyPolicyViewed extends AnalyticsEvent {
  const PrivacyPolicyViewed() : super('privacy_policy_viewed');
}

// written but not tested
final class TermsOfServiceViewed extends AnalyticsEvent {
  const TermsOfServiceViewed() : super('terms_of_service_viewed');
}

// final class LogoutActivated extends AnalyticsEvent {
//   const LogoutActivated() : super('logout_activated');
// }
// written but not tested
final class LogoutConfirmed extends AnalyticsEvent {
  const LogoutConfirmed() : super('logout_confirmed');
}

// final class LogoutCancelled extends AnalyticsEvent {
//   const LogoutCancelled() : super('logout_cancelled');
// }

// written but not tested
final class ViewPaywallFromProfile extends AnalyticsEvent {
  const ViewPaywallFromProfile() : super('view_paywall_from_profile');
}

// written but not tested
final class PaywallFromProfilePurchase extends AnalyticsEvent {
  PaywallFromProfilePurchase(String tier)
      : super(
          'paywall_from_profile_purchase',
          parameters: {
            StringAnalyticsParameter(
              'tier',
              tier,
            ),
          },
        );
}

// written but not tested
final class PurchaseFailed extends AnalyticsEvent {
  PurchaseFailed(String reason)
      : super(
          'purchase_failed',
          parameters: {
            StringAnalyticsParameter(
              'reason',
              reason,
            ),
          },
        );
}

// written but not tested
final class UploadPageVideoUploadStarted extends AnalyticsEvent {
  const UploadPageVideoUploadStarted() : super('upload_page_video_upload_started');
}

// written but not tested
final class UploadPageVideoUploadEnded extends AnalyticsEvent {
  UploadPageVideoUploadEnded(String videoPath)
      : super(
          'upload_page_video_upload_ended',
          parameters: {
            StringAnalyticsParameter('video_path', videoPath),
          },
        );
}

// written but not tested
final class UploadPageVideoUploadFailed extends AnalyticsEvent {
  UploadPageVideoUploadFailed(String reason)
      : super(
          'upload_page_video_upload_failed',
          parameters: {
            StringAnalyticsParameter('reason', reason),
          },
        );
}

// written but not tested
final class UploadPageVideoUploadCanceled extends AnalyticsEvent {
  const UploadPageVideoUploadCanceled() : super('upload_page_video_upload_canceled');
}

// written but not tested
final class UploadPageVideoAnalyzeButtonPressed extends AnalyticsEvent {
  //todo:
  UploadPageVideoAnalyzeButtonPressed({
    String videoTitle = '',
    String hashtags = '',
    String socialApp = '',
    String audience = '',
    String goal = '',
  }) : super('upload_page_video_analyze_button_pressed', parameters: {
          StringAnalyticsParameter('video_title', videoTitle),
          StringAnalyticsParameter('hashtags', hashtags),
          StringAnalyticsParameter('social_app', socialApp),
          StringAnalyticsParameter('audience', audience),
          StringAnalyticsParameter('goal', goal),
        });
}

// written but not tested
final class ProgressPageVideoAnalyzingStarted extends AnalyticsEvent {
  const ProgressPageVideoAnalyzingStarted() : super('progress_page_video_analyzing_started');
}

// written but not tested
final class ProgressPageVideoAnalyzingEnded extends AnalyticsEvent {
  const ProgressPageVideoAnalyzingEnded() : super('progress_page_video_analyzing_ended');
}

// written but not tested
final class ProgressPageVideoAnalyzingFailed extends AnalyticsEvent {
  ProgressPageVideoAnalyzingFailed(String reason)
      : super(
          'progress_page_video_analyzing_failed',
          parameters: {
            StringAnalyticsParameter('reason', reason),
          },
        );
}

// written but not tested
final class ProjectDetailPageFromProgressPageViewed extends AnalyticsEvent {
  const ProjectDetailPageFromProgressPageViewed()
      : super('project_detail_page_from_progress_page_viewed');
}

// final class ProjectDetailPageAnalyticsViewed extends AnalyticsEvent {
//   const ProjectDetailPageAnalyticsViewed() : super('project_detail_page_analytics_viewed');
// }

// final class ProjectDetailPageImprovementsViewed extends AnalyticsEvent {
//   const ProjectDetailPageImprovementsViewed() : super('project_detail_page_improvements_viewed');
// }

// final class ProjectDetailCaptionsCopied extends AnalyticsEvent {
//   const ProjectDetailCaptionsCopied() : super('project_detail_captions_copied');
// }

// final class ProjectDetailHashtagsCopied extends AnalyticsEvent {
//   const ProjectDetailHashtagsCopied() : super('project_detail_hashtags_copied');
// }

// written but not tested
final class LoginPageViewed extends AnalyticsEvent {
  const LoginPageViewed() : super('login_page_viewed');
}

// written but not tested
final class LoginPageSignIn extends AnalyticsEvent {
  final SignUpMethod method;
  LoginPageSignIn({required this.method})
      : super(
          'login_page_sign_in',
          parameters: {
            StringAnalyticsParameter('sign_in_method', method.name),
          },
        );
}

// written but not tested
final class LoginPageSignInError extends AnalyticsEvent {
  LoginPageSignInError(String error)
      : super(
          'login_page_sign_in_error',
          parameters: {
            StringAnalyticsParameter('error', error),
          },
        );
}

// written but not tested
final class AppleSignInRawNonceGenerated extends AnalyticsEvent {
  //todo:
  AppleSignInRawNonceGenerated(String rawNonce)
      : super(
          'apple_sign_in_raw_nonce_generated',
          parameters: {
            StringAnalyticsParameter('raw_nonce', rawNonce),
            const StringAnalyticsParameter('is_log', 'true'),
          },
        );
}

// written but not tested
final class AppleSignInRawNonceHashed extends AnalyticsEvent {
  //todo:
  AppleSignInRawNonceHashed(String hashedNonce)
      : super(
          'apple_sign_in_raw_nonce_hashed',
          parameters: {
            StringAnalyticsParameter('hashed_nonce', hashedNonce),
            const StringAnalyticsParameter('is_log', 'true'),
          },
        );
}

// written but not tested
final class AppleSignInCredentialGenerated extends AnalyticsEvent {
  //todo:
  AppleSignInCredentialGenerated(String credential)
      : super(
          'apple_sign_in_credential_generated',
          parameters: {
            StringAnalyticsParameter('credential', credential),
            const StringAnalyticsParameter('is_log', 'true'),
          },
        );
}

// written but not tested
final class AppleSignInIDTokenGenerated extends AnalyticsEvent {
  //todo:
  AppleSignInIDTokenGenerated(String idToken)
      : super(
          'apple_sign_in_id_token_generated',
          parameters: {
            StringAnalyticsParameter('id_token', idToken),
            const StringAnalyticsParameter('is_log', 'true'),
          },
        );
}

// written but not tested
final class AppleSignInIDTokenNull extends AnalyticsEvent {
  const AppleSignInIDTokenNull() : super('apple_sign_in_id_token_null');
}

// written but not tested
final class AppleSignInResultGenerated extends AnalyticsEvent {
  //todo:
  AppleSignInResultGenerated(String result)
      : super(
          'apple_sign_in_result_generated',
          parameters: {
            StringAnalyticsParameter('result', result),
            const StringAnalyticsParameter('is_log', 'true'),
          },
        );
}

// written but not tested
final class AppleSignInExceptionThrown extends AnalyticsEvent {
  //todo:
  AppleSignInExceptionThrown(String exception)
      : super(
          'apple_sign_in_exception_thrown',
          parameters: {
            StringAnalyticsParameter('exception', exception),
            const StringAnalyticsParameter('is_log', 'true'),
          },
        );
}

// written but not tested
final class GoogleSignInWebClientIdGenerated extends AnalyticsEvent {
  //todo:
  GoogleSignInWebClientIdGenerated(String webClientId)
      : super(
          'google_sign_in_web_client_id_generated',
          parameters: {
            StringAnalyticsParameter('web_client_id', webClientId),
            const StringAnalyticsParameter('is_log', 'true'),
          },
        );
}

// written but not tested
final class GoogleSignInIOSClientIdGenerated extends AnalyticsEvent {
  //todo:
  GoogleSignInIOSClientIdGenerated(String iosClientId)
      : super(
          'google_sign_in_ios_client_id_generated',
          parameters: {
            StringAnalyticsParameter('ios_client_id', iosClientId),
            const StringAnalyticsParameter('is_log', 'true'),
          },
        );
}

// written but not tested
final class GoogleSignInInitialized extends AnalyticsEvent {
  //todo:
  GoogleSignInInitialized(String googleSignIn)
      : super(
          'google_sign_in_initialized',
          parameters: {
            StringAnalyticsParameter('google_sign_in', googleSignIn),
            const StringAnalyticsParameter('is_log', 'true'),
          },
        );
}

// written but not tested
final class GoogleSignInUserGenerated extends AnalyticsEvent {
  //todo:
  GoogleSignInUserGenerated(String googleUser)
      : super(
          'google_sign_in_user_generated',
          parameters: {
            StringAnalyticsParameter('google_user', googleUser),
            const StringAnalyticsParameter('is_log', 'true'),
          },
        );
}

// written but not tested
final class GoogleSignInAuthGenerated extends AnalyticsEvent {
  //todo:
  GoogleSignInAuthGenerated(String googleAuth)
      : super(
          'google_sign_in_auth_generated',
          parameters: {
            StringAnalyticsParameter('google_auth', googleAuth),
            const StringAnalyticsParameter('is_log', 'true'),
          },
        );
}

// written but not tested
final class GoogleSignInAccessTokenGenerated extends AnalyticsEvent {
  //todo:
  GoogleSignInAccessTokenGenerated(String accessToken)
      : super(
          'google_sign_in_access_token_generated',
          parameters: {
            StringAnalyticsParameter('access_token', accessToken),
            const StringAnalyticsParameter('is_log', 'true'),
          },
        );
}

// written but not tested
final class GoogleSignInIDTokenGenerated extends AnalyticsEvent {
  //todo:
  GoogleSignInIDTokenGenerated(String idToken)
      : super(
          'google_sign_in_id_token_generated',
          parameters: {
            StringAnalyticsParameter('id_token', idToken),
            const StringAnalyticsParameter('is_log', 'true'),
          },
        );
}

// written but not tested
final class GoogleSignInIDTokenNull extends AnalyticsEvent {
  //todo:
  GoogleSignInIDTokenNull()
      : super('google_sign_in_id_token_null', parameters: {
          const StringAnalyticsParameter('is_log', 'true'),
        });
}

// written but not tested
final class GoogleSignInResultGenerated extends AnalyticsEvent {
  //todo:
  GoogleSignInResultGenerated(String result)
      : super(
          'google_sign_in_result_generated',
          parameters: {
            StringAnalyticsParameter('result', result),
            const StringAnalyticsParameter('is_log', 'true'),
          },
        );
}

// written but not tested
final class GoogleSignInUserNull extends AnalyticsEvent {
  //todo:
  GoogleSignInUserNull()
      : super('google_sign_in_user_null', parameters: {
          const StringAnalyticsParameter('is_log', 'true'),
        });
}

// written but not tested
final class GoogleSignInAccessTokenNull extends AnalyticsEvent {
  //todo:
  GoogleSignInAccessTokenNull()
      : super('google_sign_in_access_token_null', parameters: {
          const StringAnalyticsParameter('is_log', 'true'),
        });
}

// written but not tested
final class GoogleSignInExceptionThrown extends AnalyticsEvent {
  //todo:
  GoogleSignInExceptionThrown(String exception)
      : super(
          'google_sign_in_exception_thrown',
          parameters: {
            StringAnalyticsParameter('exception', exception),
            const StringAnalyticsParameter('is_log', 'true'),
          },
        );
}

/// It's working fine
final class UserSavedToDB extends AnalyticsEvent {
  UserSavedToDB(String user)
      : super(
          'user_saved_to_db',
          parameters: {StringAnalyticsParameter('user', user)},
        );
}

// written but not tested
final class UserSavedToDBExceptionThrown extends AnalyticsEvent {
  UserSavedToDBExceptionThrown(String exception)
      : super(
          'user_saved_to_db_exception_thrown',
          parameters: {StringAnalyticsParameter('exception', exception)},
        );
}

// written but not tested
final class GetUserFromDB extends AnalyticsEvent {
  GetUserFromDB(String user)
      : super(
          'get_user_from_db',
          parameters: {StringAnalyticsParameter('user', user)},
        );
}

// written but not tested
final class GetUserFromDBExceptionThrown extends AnalyticsEvent {
  GetUserFromDBExceptionThrown(String exception)
      : super(
          'get_user_from_db_exception_thrown',
          parameters: {StringAnalyticsParameter('exception', exception)},
        );
}

// written but not tested
final class GetCurrentSubscription extends AnalyticsEvent {
  GetCurrentSubscription(String subscription)
      : super(
          'get_current_subscription',
          parameters: {StringAnalyticsParameter('subscription', subscription)},
        );
}

// written but not tested
final class GetCurrentSubscriptionExceptionThrown extends AnalyticsEvent {
  GetCurrentSubscriptionExceptionThrown(String exception)
      : super(
          'get_current_subscription_exception_thrown',
          parameters: {StringAnalyticsParameter('exception', exception)},
        );
}

// written but not tested
final class GetAvailableProductsIsConfigured extends AnalyticsEvent {
  GetAvailableProductsIsConfigured(String isConfigured)
      : super(
          'get_available_products_is_configured',
          parameters: {StringAnalyticsParameter('is_configured', isConfigured)},
        );
}

// written but not tested
final class GetAvailableProductsIsConfiguredNull extends AnalyticsEvent {
  GetAvailableProductsIsConfiguredNull(String isConfigured)
      : super(
          'get_available_products_is_configured_null',
          parameters: {StringAnalyticsParameter('is_configured', isConfigured)},
        );
}

// written but not tested
final class GetAvailableProductsResult extends AnalyticsEvent {
  GetAvailableProductsResult(String result)
      : super(
          'get_available_products_result',
          parameters: {StringAnalyticsParameter('result', result)},
        );
}

// written but not tested
final class GetAvailableProductsExceptionThrown extends AnalyticsEvent {
  GetAvailableProductsExceptionThrown(String exception)
      : super(
          'get_available_products_exception_thrown',
          parameters: {StringAnalyticsParameter('exception', exception)},
        );
}

// written but not tested
final class PurchaseProduct extends AnalyticsEvent {
  PurchaseProduct(String product)
      : super(
          'purchase_product',
          parameters: {StringAnalyticsParameter('product', product)},
        );
}

// written but not tested
final class PurchaseProductResult extends AnalyticsEvent {
  PurchaseProductResult(String result)
      : super(
          'purchase_product_result',
          parameters: {StringAnalyticsParameter('result', result)},
        );
}

// written but not tested
final class PurchaseProductExceptionThrown extends AnalyticsEvent {
  PurchaseProductExceptionThrown(String exception)
      : super(
          'purchase_product_exception_thrown',
          parameters: {StringAnalyticsParameter('exception', exception)},
        );
}

// written but not tested
final class PurchaseProductCancelled extends AnalyticsEvent {
  PurchaseProductCancelled(String errorCode)
      : super(
          'purchase_product_cancelled',
          parameters: {StringAnalyticsParameter('error_code', errorCode)},
        );
}

// written but not tested
final class PurchaseProductNotAllowed extends AnalyticsEvent {
  PurchaseProductNotAllowed(String errorCode)
      : super(
          'purchase_product_not_allowed',
          parameters: {StringAnalyticsParameter('error_code', errorCode)},
        );
}

// written but not tested
final class DeleteAccount extends AnalyticsEvent {
  DeleteAccount(String userId)
      : super(
          'delete_account',
          parameters: {StringAnalyticsParameter('user_id', userId)},
        );
}

// written but not tested
final class DeleteAccountResult extends AnalyticsEvent {
  DeleteAccountResult(String userId)
      : super(
          'delete_account_result',
          parameters: {StringAnalyticsParameter('user_id', userId)},
        );
}

// written but not tested
final class DeleteAccountExceptionThrown extends AnalyticsEvent {
  DeleteAccountExceptionThrown(String exception)
      : super(
          'delete_account_exception_thrown',
          parameters: {StringAnalyticsParameter('exception', exception)},
        );
}

final class AppRunnerInitializationFailed extends AnalyticsEvent {
  AppRunnerInitializationFailed(String error, String stackTrace)
      : super(
          'app_runner_initialization_failed',
          parameters: {
            StringAnalyticsParameter('error', error),
            StringAnalyticsParameter('stack_trace', stackTrace),
          },
        );
}

final class AppRunnerUncaughtError extends AnalyticsEvent {
  AppRunnerUncaughtError(String error, String stackTrace)
      : super(
          'app_runner_uncaught_error',
          parameters: {
            StringAnalyticsParameter('error', error),
            StringAnalyticsParameter('stack_trace', stackTrace),
          },
        );
}
