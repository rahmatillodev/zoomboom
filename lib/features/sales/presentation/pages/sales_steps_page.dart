// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:intl/intl.dart';
// import 'package:purchases_flutter/purchases_flutter.dart';
// import 'package:zoom_boom/core/navigation/routes.dart';
// import 'package:zoom_boom/core/services/analytics/analytics_events.dart';
// import 'package:zoom_boom/core/theme/colors.dart';
// import 'package:zoom_boom/core/theme/fonts.dart';
// import 'package:zoom_boom/core/widgets/app_animations.dart';
// import 'package:zoom_boom/core/widgets/app_buttons.dart';
// import 'package:zoom_boom/features/app/app_runner/pages/dependencies_scope.dart';
// import 'package:zoom_boom/features/profile/presentation/bloc/profile_bloc.dart';
// import 'package:zoom_boom/features/sales/presentation/widgets/custom_vertical_stepper_widget.dart';
// import 'package:zoom_boom/features/upload/presentation/widgets/upload_bottom_sheet.dart';

// class SalesStepsPage extends StatefulWidget {
//   const SalesStepsPage({required this.product, super.key});

//   final StoreProduct product;

//   @override
//   State<SalesStepsPage> createState() => _SalesStepsPageState();
// }

// class _SalesStepsPageState extends State<SalesStepsPage> {
//   @override
//   void initState() {
//     super.initState();
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       final mixpanel = DependenciesScope.of(context).analyticsReporter;
//       mixpanel.logEvent(event: const OnboardingPaywallTrialViewed());
//     });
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
//         if (state.isTrialPurchaseSuccess) {
//           final mixpanel = DependenciesScope.of(context).analyticsReporter;
//           mixpanel.logEvent(event: OnboardingPaywallTrialPurchased(widget.product.identifier));

//           context.read<ProfileBloc>().add(const ProfileEvent.getCurrentSubscription());
//           context.popRoute<void>();
//         }

//         if (state.purchaseErrorMessage != null) {
//           showBottomSheetErrorMessage();
//         }
//       },
//       listenWhen: (previous, current) =>
//           (previous.isTrialPurchaseSuccess != current.isTrialPurchaseSuccess &&
//               current.isTrialPurchaseSuccess) ||
//           (previous.purchaseErrorMessage != current.purchaseErrorMessage &&
//               current.purchaseErrorMessage != null),
//       builder: (context, state) {
//         if (state.isLoading) {
//           return const Scaffold(
//             backgroundColor: AppColors.almostBlack,
//             body: AppLoadingIndicator(),
//           );
//         }
//         return Scaffold(
//           backgroundColor: AppColors.almostBlack,
//           body: Padding(
//             padding: EdgeInsets.symmetric(horizontal: 24.w),
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 const Spacer(),
//                 Text(
//                   'How your free \ntrial works',
//                   textAlign: TextAlign.center,
//                   style: AppFonts.semibold32(),
//                 ),
//                 24.verticalSpace,
//                 const CustomVerticalStepperWidget(),
//                 const Spacer(),
//                 RichText(
//                   textAlign: TextAlign.center,
//                   text: TextSpan(
//                     children: [
//                       TextSpan(
//                         text: '3-days free, then ',
//                         style: AppFonts.medium14(
//                           color: AppColors.greyText,
//                           font: AppFontFamily.poppins,
//                         ),
//                       ),
//                       TextSpan(
//                         text:
//                             '${NumberFormat.simpleCurrency(name: widget.product.currencyCode).currencySymbol}'
//                             '${widget.product.price.toStringAsFixed(2)} yearly',
//                         style: AppFonts.bold14(
//                           color: AppColors.greyText,
//                           font: AppFontFamily.poppins,
//                         ),
//                       ),
//                       // TextSpan(
//                       //   text: '(paid annually)',
//                       //   style: AppFonts.regular14(
//                       //     color: AppColors.greyText,
//                       //     font: AppFontFamily.poppins,
//                       //   ),
//                       // ),
//                     ],
//                   ),
//                 ),
//                 Padding(
//                   padding: EdgeInsets.only(bottom: 56.h, top: 8.h),
//                   child: SizedBox(
//                     width: double.infinity,
//                     child: AppPrimaryButton(
//                       onPressed: () {
//                         context.read<ProfileBloc>().add(ProfileEvent.purchaseProduct(
//                               product: widget.product,
//                               isTrial: true,
//                             ));
//                       },
//                       text: 'Let’s Go Viral',
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         );
//       },
//     );
//   }
// }
