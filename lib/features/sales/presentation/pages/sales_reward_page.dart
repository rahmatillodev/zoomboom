import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:zoom_boom/core/navigation/routes.dart';
import 'package:zoom_boom/core/services/analytics/posthog/analytics_events.dart';
import 'package:zoom_boom/core/theme/colors.dart';
import 'package:zoom_boom/core/theme/fonts.dart';
import 'package:zoom_boom/core/widgets/app_buttons.dart';
import 'package:zoom_boom/features/app/app_runner/pages/dependencies_scope.dart';
import 'package:zoom_boom/features/sales/presentation/widgets/gift_container_widget.dart';

class SalesRewardPage extends StatefulWidget {
  const SalesRewardPage({super.key});

  @override
  State<SalesRewardPage> createState() => _SalesRewardPageState();
}

class _SalesRewardPageState extends State<SalesRewardPage> {
  late ConfettiController _confettiController;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final mixpanel = DependenciesScope.of(context).analyticsReporter;
      mixpanel.logEvent(event: const OnboardingSalesDiscountViewed());
    });

    _confettiController = ConfettiController(duration: const Duration(seconds: 3));

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(const Duration(milliseconds: 100), () {
        _confettiController.play();
      });
    });
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.almostBlack,
      body: Stack(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 24.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(flex: 2),
                Text(
                  '🌟 Perfect Score!',
                  style: AppFonts.semibold40(),
                ),
                4.verticalSpace,
                RichText(
                  textAlign: TextAlign.center,
                  text: TextSpan(
                    style: AppFonts.semibold16(),
                    children: [
                      const TextSpan(text: 'You nailed it —'),
                      TextSpan(
                        text: ' ZoomBoom AI ',
                        style: AppFonts.bold16(
                          color: AppColors.lightGreen,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                      const TextSpan(text: ' is definitely your thing.'),
                    ],
                  ),
                ),
                const Spacer(flex: 2),
                const GiftContainerWidget(),
                16.verticalSpace,
                Text(
                  "For your first plan — just because \nyou're that good.",
                  textAlign: TextAlign.center,
                  style: AppFonts.semibold14(color: AppColors.darkGrey),
                ),
                const Spacer(flex: 3),
                Padding(
                  padding: EdgeInsets.fromLTRB(0.w, 24.h, 0.w, 48.h),
                  child: SizedBox(
                    width: double.infinity,
                    child: AppPrimaryButton(
                      text: 'Claim My Discount',
                      onPressed: () {
                        context.pushRoute(AppRoutes.onbordingPaywallPage(context));
                      },
                    ),
                  ),
                ),
              ],
            ),
          ),
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              emissionFrequency: 0.05,
              numberOfParticles: 20,
              maxBlastForce: 30,
              minBlastForce: 10,
              gravity: 0.3,
              colors: const [
                Colors.green,
                Colors.blue,
                Colors.pink,
                Colors.orange,
                Colors.purple,
                Colors.yellow,
              ],
            ),
          ),
        ],
      ),
    );
  }
}
