import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:zoom_boom/core/services/analytics/posthog/analytics_events.dart';
import 'package:zoom_boom/core/theme/colors.dart';
import 'package:zoom_boom/core/theme/fonts.dart';
import 'package:zoom_boom/core/widgets/app_animations.dart';
import 'package:zoom_boom/core/widgets/app_buttons.dart';
import 'package:zoom_boom/features/app/app_runner/pages/dependencies_scope.dart';
import 'package:zoom_boom/features/app/initializer/presentation/bloc/initializer_bloc.dart';
import 'package:zoom_boom/features/profile/presentation/bloc/profile_bloc.dart';
import 'package:zoom_boom/features/profile/presentation/widgets/confirm_action_modal.dart';
import 'package:zoom_boom/features/profile/presentation/widgets/legal_document_bottom_sheet.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final mixpanel = DependenciesScope.of(context).analyticsReporter;
      mixpanel.logEvent(event: const ProfilePageViewed());

      // TODO(subs): Uncomment this when we have a subscription handler
      // Fetch current subscription when page loads
      context.read<ProfileBloc>().add(const ProfileEvent.getCurrentSubscription());
    });
  }

  String _getProductLabel(String identifier) {
    if (identifier.contains('yearly.29.99')) {
      return 'Yearly';
    } else if (identifier.contains('yearly.29.99.trial')) {
      return 'Trial';
    } else if (identifier.contains('monthly')) {
      return 'Monthly';
    } else if (identifier.contains('weekly')) {
      return 'Weekly';
    }
    return 'Free Plan';
  }

  String _getExpirationDate(String? expirationDate) {
    return DateFormat('dd.MM.yyyy')
        .format(DateTime.parse(expirationDate ?? DateTime.now().toString()));
  }

  @override
  Widget build(BuildContext context) {
    final userName = context.read<ProfileBloc>().state.userFromDB?.firstName ?? 'User';
    final userAvatarName = userName.isNotEmpty ? userName.substring(0, 1).toUpperCase() : 'Z';
    // final userAvatar = "assets/images/user_avatar.png";
    final userEmail = context.read<ProfileBloc>().state.userFromDB?.email ?? 'user@example.com';

    return BlocConsumer<ProfileBloc, ProfileState>(
      listener: (context, state) {
        if (state.isDeleteAccountSuccess) {
          context.read<InitializerBloc>().add(const InitializerEvent.checkStatus());
          context.read<ProfileBloc>().add(const ProfileEvent.clearAllStates());
        }
      },
      listenWhen: (previous, current) =>
          previous.isDeleteAccountSuccess != current.isDeleteAccountSuccess &&
          current.isDeleteAccountSuccess,
      builder: (context, state) {
        return Scaffold(
          backgroundColor: AppColors.almostBlack,
          body: SafeArea(
            child: state.isLoading
                ? const Center(child: AppLoadingIndicator())
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      32.verticalSpace,
                      Padding(
                        padding: EdgeInsets.only(left: 24.w),
                        child: Text('Profile', style: AppFonts.semibold32()),
                      ),
                      8.verticalSpace,
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12.w),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 50.w,
                              height: 50.h,
                              decoration: BoxDecoration(
                                color: AppColors.lightGrey,
                                borderRadius: BorderRadius.circular(100),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                userAvatarName,
                                style: AppFonts.medium32(
                                  font: AppFontFamily.poppins,
                                  color: AppColors.black,
                                ),
                              ),
                            ),
                            8.verticalSpace,
                            Text(
                              userName,
                              style: AppFonts.regular24(font: AppFontFamily.poppins),
                            ),
                            8.verticalSpace,
                            Text(
                              userEmail,
                              style: AppFonts.regular14(font: AppFontFamily.poppins),
                            ),
                            12.verticalSpace,
                            Container(
                              width: double.infinity,
                              padding: EdgeInsets.symmetric(
                                horizontal: 16.w,
                                vertical: 12.h,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.deepPurple,
                                borderRadius: BorderRadius.circular(8.r),
                                border: Border.all(
                                  color: AppColors.lightBorderColor,
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        _getProductLabel(
                                          state.currentSubscription?.productIdentifier ?? '',
                                        ),
                                        style: AppFonts.bold18(
                                          font: AppFontFamily.poppins,
                                        ),
                                      ),
                                      Text(
                                        'Expires: ${_getExpirationDate(state.currentSubscription?.expirationDate)}',
                                        style: AppFonts.regular16(
                                          font: AppFontFamily.poppins,
                                        ),
                                      ),
                                    ],
                                  ),
                                  // InkWell(
                                  //   onTap: () {
                                  //     context.pushRoute(
                                  //         AppRoutes.profilePricingPage(context, isFromLogin: true));
                                  //   },
                                  //   child: Container(
                                  //     padding: EdgeInsets.symmetric(
                                  //       horizontal: 16.w,
                                  //       vertical: 10.h,
                                  //     ),
                                  //     decoration: BoxDecoration(
                                  //       color: AppColors.lightGreen,
                                  //       borderRadius: BorderRadius.circular(6.r),
                                  //     ),
                                  //     child: Row(
                                  //       spacing: 8.w,
                                  //       children: [
                                  //         Text(
                                  //           'Upgrade Plan',
                                  //           style: AppFonts.medium14(
                                  //             color: AppColors.black,
                                  //           ),
                                  //         ),
                                  //         const Icon(
                                  //           LucideIcons.shoppingCart400,
                                  //           size: 14,
                                  //           color: AppColors.black,
                                  //         ),
                                  //       ],
                                  //     ),
                                  //   ),
                                  // ),
                                ],
                              ),
                            ),
                            12.verticalSpace,
                            Container(
                              padding: EdgeInsets.symmetric(vertical: 8.w),
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: AppColors.deepPurple,
                                borderRadius: BorderRadius.circular(8.r),
                                border: Border.all(color: AppColors.greyText),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  TextButton(
                                    onPressed: () {
                                      final analytics =
                                          DependenciesScope.of(context).analyticsReporter;
                                      analytics.logEvent(event: const PrivacyPolicyViewed());
                                      showLegalDocument(
                                        context,
                                        jsonPath: 'assets/json/privacy_policy.json',
                                      );
                                    },
                                    child: SizedBox(
                                      width: double.infinity,
                                      child: Text(
                                        'Privacy Policy',
                                        style: AppFonts.regular18(),
                                      ),
                                    ),
                                  ),
                                  Divider(
                                    color: AppColors.greyText,
                                    thickness: 1,
                                    indent: 12.w,
                                    endIndent: 12.w,
                                  ),
                                  TextButton(
                                    onPressed: () {
                                      final analytics =
                                          DependenciesScope.of(context).analyticsReporter;
                                      analytics.logEvent(event: const TermsOfServiceViewed());
                                      showLegalDocument(
                                        context,
                                        jsonPath: 'assets/json/terms_and_conditions.json',
                                      );
                                    },
                                    child: SizedBox(
                                      width: double.infinity,
                                      child: Text(
                                        'Terms & Conditions',
                                        style: AppFonts.regular18(),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            48.verticalSpace,
                            AppSecondaryButton(
                              onPressed: () {
                                showCupertinoDialog<void>(
                                    context: context,
                                    builder: (c) {
                                      final mixpanel =
                                          DependenciesScope.of(context).analyticsReporter;
                                      return ConfirmActionModal(
                                        title: 'Logout',
                                        description:
                                            'Are you sure you want to log out of your account?',
                                        confirmText: 'Logout',
                                        onConfirm: () {
                                          mixpanel.logEvent(event: const LogoutConfirmed());
                                          mixpanel.clearUser();
                                          context
                                              .read<InitializerBloc>()
                                              .add(const InitializerEvent.logOut());
                                          context
                                              .read<ProfileBloc>()
                                              .add(const ProfileEvent.clearAllStates());
                                        },
                                      );
                                    });
                              },
                              text: 'Logout',
                              icon: const Icon(LucideIcons.logOut, size: 16),
                            ),
                            12.verticalSpace,
                            AppSecondaryButton(
                              onPressed: () {
                                showCupertinoDialog<void>(
                                    context: context,
                                    builder: (c) {
                                      final mixpanel =
                                          DependenciesScope.of(context).analyticsReporter;

                                      return ConfirmActionModal(
                                        title: 'Delete Account',
                                        description:
                                            'This action is irreversible. Do you really want to delete your account?',
                                        confirmText: 'Delete',
                                        onConfirm: () {
                                          mixpanel.logEvent(
                                            event: const AccountDeletionConfirmed(),
                                          );
                                          context
                                              .read<ProfileBloc>()
                                              .add(const ProfileEvent.deleteAccount());
                                        },
                                      );
                                    });
                              },
                              text: 'Delete Account',
                              icon: const Icon(
                                LucideIcons.trash2,
                                size: 16,
                                color: AppColors.dangerBaseTextColor,
                              ),
                              color: AppColors.dangerBase.withValues(alpha: 0.3),
                              borderColor: AppColors.danger,
                              textColor: AppColors.dangerBaseTextColor,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
          ),
        );
      },
    );
  }
}
