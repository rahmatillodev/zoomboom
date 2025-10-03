// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:intl/intl.dart';
// import 'package:lucide_icons_flutter/lucide_icons.dart';
// import 'package:zoom_boom/core/navigation/routes.dart';
// import 'package:zoom_boom/core/services/analytics/posthog/analytics_events.dart';
// import 'package:zoom_boom/core/theme/colors.dart';
// import 'package:zoom_boom/core/theme/fonts.dart';
// import 'package:zoom_boom/core/widgets/app_animations.dart';
// import 'package:zoom_boom/core/widgets/app_buttons.dart';
// import 'package:zoom_boom/features/app/app_runner/pages/dependencies_scope.dart';
// import 'package:zoom_boom/features/auth/presentation/bloc/auth/auth_bloc.dart';
// import 'package:zoom_boom/features/profile/presentation/bloc/profile_bloc.dart';
// import 'package:zoom_boom/features/sales/presentation/widgets/gift_container_widget.dart';
// import 'package:zoom_boom/features/sales/presentation/widgets/pricing_option_widget.dart';
// import 'package:zoom_boom/features/upload/presentation/widgets/upload_bottom_sheet.dart';

// class ProfilePricingPage extends StatefulWidget {
//   final bool isFromLogin;
//   const ProfilePricingPage({required this.isFromLogin, super.key});

//   @override
//   State<ProfilePricingPage> createState() => _ProfilePricingPageState();
// }

// class _ProfilePricingPageState extends State<ProfilePricingPage> {
//   late String selectedIndex;
//   String? text;

//   @override
//   void initState() {
//     super.initState();
//     setState(() {
//       selectedIndex = 'pro.version.weekly.2.99';
//     });
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       // context.read<AuthBloc>().add(const AuthEvent.setUserStatus(isNewUser: true));

//       final mixpanel = DependenciesScope.of(context).analyticsReporter;
//       if (widget.isFromLogin) {
//         mixpanel.logEvent(event: const ViewPaywallFromProfile());
//       } else {
//         mixpanel.logEvent(event:  OnboardingPaywallViewed(type: 'profile'));
//       }
//     });

//     context.read<ProfileBloc>().add(const ProfileEvent.getAvailableProducts());

//     if (widget.isFromLogin) {
//       text = 'CURRENT PLAN';
//     } else {
//       text = "🤩EVERYONE'S FAVORITE";
//     }
//   }

//   Future<void> showBottomSheetErrorMessage() async {
//     return showModalBottomSheet(
//       context: context,
//       backgroundColor: AppColors.deepPurple,
//       shape: RoundedRectangleBorder(
//         borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
//       ),
//       builder: (c) {
//         return UploadBottomSheet(
//           title: 'Something went wrong',
//           description: 'Oops! Looks like something broke. Let’s try that again.',
//           buttonText: 'Try Again',
//           onPressed: () {
//             context.read<ProfileBloc>().add(const ProfileEvent.getAvailableProducts());
//           },
//         );
//       },
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return BlocConsumer<ProfileBloc, ProfileState>(
//       listener: (context, state) {
//         if (state.isPurchaseSuccess) {
//           if (widget.isFromLogin) {
//             final mixpanel = DependenciesScope.of(context).analyticsReporter;
//             mixpanel.logEvent(event: PaywallFromProfilePurchase(selectedIndex));
//           } else {
//             final mixpanel = DependenciesScope.of(context).analyticsReporter;
//             mixpanel.logEvent(event: OnboardingPaywallPurchase(selectedIndex));
//           }
//           context.read<ProfileBloc>().add(const ProfileEvent.getCurrentSubscription());
//         }

//         if (state.errorMessage != null || state.purchaseErrorMessage != null) {
//           showBottomSheetErrorMessage();
//         }

//         if (state.purchaseErrorMessage != null) {
//           final analytics = DependenciesScope.of(context).analyticsReporter;
//           analytics.logEvent(event: PurchaseFailed(state.purchaseErrorMessage!));
//         }

//         if (state.currentSubscription != null) {
//           if (!widget.isFromLogin) {
//             context.read<AuthBloc>().add(
//                   const AuthEvent.setUserStatus(isNewUser: false),
//                 );
//             context.pushRoute(AppRoutes.loginPage(context));
//           } else {
//             context.pushAndRemoveUntilRoute<void>(AppRoutes.mainPage(context));
//           }
//         }
//       },
//       listenWhen: (previous, current) =>
//           (previous.currentSubscription != current.currentSubscription &&
//               current.currentSubscription != null) ||
//           (previous.isPurchaseSuccess != current.isPurchaseSuccess && current.isPurchaseSuccess) ||
//           (previous.purchaseErrorMessage != current.purchaseErrorMessage &&
//               current.purchaseErrorMessage != null),
//       builder: (context, state) {
//         final products = [...state.availableProducts ?? []];
//         products.removeWhere((element) => element.identifier.contains('trial'));

//         return PopScope(
//           canPop: widget.isFromLogin,
//           child: Scaffold(
//             appBar: widget.isFromLogin
//                 ? AppBar(
//                     title: const AppBackButton(),
//                     automaticallyImplyLeading: false,
//                     centerTitle: false,
//                     backgroundColor: AppColors.almostBlack,
//                   )
//                 : null,
//             backgroundColor: AppColors.almostBlack,
//             body: Padding(
//               padding: EdgeInsets.symmetric(horizontal: 24.w),
//               child: SizedBox(
//                 width: double.infinity,
//                 child: Column(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     if (widget.isFromLogin) ...[
//                       Container(
//                         width: 52.w,
//                         height: 52.h,
//                         alignment: Alignment.center,
//                         decoration: BoxDecoration(
//                           color: AppColors.almostBlack,
//                           border: Border.all(),
//                           shape: BoxShape.circle,
//                           boxShadow: const [
//                             BoxShadow(
//                               color: AppColors.lightGreen,
//                               blurRadius: 2,
//                             ),
//                           ],
//                         ),
//                         child: Icon(
//                           LucideIcons.crown400,
//                           size: 30.sp,
//                           color: AppColors.lightGreen,
//                         ),
//                       ),
//                       Text(
//                         'Start Going Viral',
//                         style: AppFonts.semibold32(font: AppFontFamily.kumbhSans),
//                       ),
//                       12.verticalSpace,
//                       Text(
//                         'Unlock your full potential \nwith ZoomBoom+',
//                         textAlign: TextAlign.center,
//                         style: AppFonts.medium16(
//                           color: AppColors.greyText,
//                           font: AppFontFamily.poppins,
//                         ),
//                       ),
//                       const Spacer(),
//                     ],

//                     /// profile page onboarding
//                     if (!widget.isFromLogin) ...[
//                       const Spacer(
//                         flex: 6,
//                       ),
//                       const GiftContainerWidget(),
//                       8.verticalSpace,
//                       Text(
//                         textAlign: TextAlign.center,
//                         "For your first plan — just because \nyou're that good.",
//                         style: AppFonts.semibold14(color: AppColors.darkGrey),
//                       ),
//                       12.verticalSpace,
//                       // const Spacer(),
//                     ],
//                     if (state.isLoading) ...[
//                       const Spacer(
//                         flex: 2,
//                       ),
//                       Center(
//                           child: Padding(
//                         padding: EdgeInsets.all(50.h),
//                         child: const AppLoadingIndicator(),
//                       )),
//                       const Spacer(flex: 8),
//                     ] else ...[
//                       if (products.isNotEmpty) ...[
//                         ListView.separated(
//                           shrinkWrap: true,
//                           physics: const NeverScrollableScrollPhysics(),
//                           itemCount: products.length,
//                           separatorBuilder: (context, index) => 12.verticalSpace,
//                           itemBuilder: (context, index) {
//                             final product = products[index];
//                             final calculatedOldPrice = product.price / 0.75;
//                             final oldPriceRounded = calculatedOldPrice.floorToDouble() + 0.99;

//                             final isCurrentPlan = state.currentSubscription != null &&
//                                 products[index]
//                                     .identifier
//                                     .contains(state.currentSubscription!.productIdentifier);

//                             if (products[index].identifier.contains('yearly') &&
//                                 state.currentSubscription == null) {
//                               text = "🤩EVERYONE'S FAVORITE";
//                             } else if (widget.isFromLogin && isCurrentPlan) {
//                               text = 'CURRENT PLAN';
//                             } else {
//                               text = null;
//                             }

//                             return PricingOptionWidget(
//                               onTap: () {
//                                 setState(() => selectedIndex = product.identifier);
//                               },
//                               title: product.identifier.contains('weekly')
//                                   ? 'Weekly'
//                                   : product.identifier.contains('monthly')
//                                       ? 'Monthly'
//                                       : product.identifier.contains('yearly')
//                                           ? 'Yearly'
//                                           : '',
//                               price:
//                                   '${NumberFormat.simpleCurrency(name: product.currencyCode).currencySymbol}'
//                                   '${product.price.toStringAsFixed(2)}',
//                               oldPrice:
//                                   '${NumberFormat.simpleCurrency(name: product.currencyCode).currencySymbol}'
//                                   '${oldPriceRounded.toStringAsFixed(2)}',
//                               isSelected: selectedIndex == product.identifier,
//                               lineThrough: false,
//                               text: text,
//                               tag:
//                                   products[index].identifier.contains('yearly') ? 'Save 80%' : null,
//                             );
//                           },
//                         ),
//                         Align(
//                           alignment: Alignment.centerLeft,
//                           child: Text(
//                             'With subscriptions you will get:',
//                             style: AppFonts.semibold16(
//                               color: AppColors.lightGreen,
//                               font: AppFontFamily.poppins,
//                             ),
//                           ),
//                         ),
//                         4.verticalSpace,
//                         Align(
//                           alignment: Alignment.centerLeft,
//                           child: Text(
//                             '• unlimited uploads \n'
//                             '• analyze your video with 22 metrics \n'
//                             '• get ai suggestions to go viral \n'
//                             '• Cancel anytime & no questions asked',
//                             style: AppFonts.medium14(color: AppColors.greyText),
//                           ),
//                         ),
//                         const Spacer(),
//                         8.verticalSpace,
//                         SizedBox(
//                           width: double.infinity,
//                           child: AppPrimaryButton(
//                             onPressed: () {
//                               context.read<ProfileBloc>().add(ProfileEvent.purchaseProduct(
//                                     product:
//                                         products.firstWhere((p) => p.identifier == selectedIndex),
//                                   ));
//                             },
//                             text: 'Continue',
//                           ),
//                         ),
//                         if (!widget.isFromLogin) ...[
//                           TextButton(
//                             onPressed: () {
//                               final trialProduct = state.availableProducts?.firstWhere(
//                                 (p) => p.identifier.contains('trial'),
//                               );
//                               if (trialProduct != null) {
//                                 context.pushRoute(AppRoutes.salesStepsPage(context, trialProduct));
//                               }
//                             },
//                             child: Text(
//                               'Want to try for free?',
//                               style: AppFonts.medium14(
//                                 font: AppFontFamily.poppins,
//                                 color: AppColors.lightGreen,
//                               ),
//                             ),
//                           ),
//                           const Spacer(),
//                         ] else ...[
//                           const Spacer(),
//                         ]
//                       ] else ...[
//                         const Spacer(flex: 4),
//                       ]
//                     ],
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
// }

 // PricingOptionWidget(
                        //   title: 'Weekly',
                        //   price: '0.99\$',
                        //   oldPrice: 'week',
                        //   isSelected: selectedIndex == 'com.ahsanlabs.zoomboom.weekly.299',
                        //   onTap: () {
                        //     setState(() => selectedIndex = 'com.ahsanlabs.zoomboom.weekly.299');
                        //   },
                        //   lineThrough: false,
                        // ),
                        // 12.verticalSpace,
                        // PricingOptionWidget(
                        //   title: 'Monthly',
                        //   price: '2.99\$',
                        //   oldPrice: 'month',
                        //   isSelected: selectedIndex == 'com.ahsanlabs.zoomboom.monthly.299',
                        //   onTap: () {
                        //     setState(() => selectedIndex = 'com.ahsanlabs.zoomboom.monthly.299');
                        //   },
                        //   lineThrough: false,
                        //   text: text,
                        // ),
                        // 12.verticalSpace,
                        // PricingOptionWidget(
                        //   title: 'Yearly',
                        //   price: '11.88\$',
                        //   oldPrice: 'year',
                        //   isSelected: selectedIndex == 'com.ahsanlabs.zoomboom.yearly.1188',
                        //   onTap: () {
                        //     setState(() => selectedIndex = 'com.ahsanlabs.zoomboom.yearly.1188');
                        //   },
                        //   lineThrough: false,
                        //   tag: 'Save 80%',
                        // ),
