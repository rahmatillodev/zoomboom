import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:syncfusion_flutter_charts/charts.dart';
import 'package:zoom_boom/core/services/analytics/posthog/analytics_events.dart';
import 'package:zoom_boom/core/theme/colors.dart';
import 'package:zoom_boom/core/theme/fonts.dart';
import 'package:zoom_boom/features/app/app_runner/pages/dependencies_scope.dart';

class OnboardingPageChart extends StatefulWidget {
  const OnboardingPageChart({super.key});

  @override
  State<OnboardingPageChart> createState() => _OnboardingPageChartState();
}

class _OnboardingPageChartState extends State<OnboardingPageChart> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final mixpanel = DependenciesScope.of(context).analyticsReporter;
      mixpanel.logEvent(event: const OnBoardingUserGrowthChartPageVisited());
    });
  }

  final List<_GrowthData> zoomBoomData = [
    _GrowthData(0, 1),
    _GrowthData(1, 5),
    _GrowthData(2, 10),
    _GrowthData(3, 15),
    _GrowthData(4, 20),
    _GrowthData(5, 25),
    _GrowthData(6, 30),
    _GrowthData(7, 50),
  ];

  final List<_GrowthData> averageData = [
    _GrowthData(0, 1),
    _GrowthData(1, 6),
    _GrowthData(2, 9),
    _GrowthData(3, 12),
    _GrowthData(4, 1.1),
    _GrowthData(5, 1),
    _GrowthData(6, 0.9),
    _GrowthData(7, 0.8),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          children: [
            const Spacer(),
            RichText(
              textAlign: TextAlign.center,
              text: TextSpan(
                style: AppFonts.semibold24().copyWith(
                  height: 1.4,
                  letterSpacing: 0.2,
                ),
                children: [
                  const TextSpan(text: 'Average User Growth!\nImpact of the'),
                  TextSpan(
                    text: ' ZoomBoom AI',
                    style: AppFonts.semibold24(
                      color: AppColors.lightGreen,
                      fontStyle: FontStyle.italic,
                    ).copyWith(height: 1.4, letterSpacing: 0.2),
                  ),
                ],
              ),
            ),
            const Spacer(flex: 2),
            Container(
              decoration: BoxDecoration(
                color: AppColors.deepPurple,
                borderRadius: BorderRadius.circular(16.r),
              ),
              height: 295.h,
              width: double.infinity,
              child: SfCartesianChart(
                backgroundColor: AppColors.transparent,
                plotAreaBorderWidth: 0,
                legend: Legend(
                  isVisible: true,
                  position: LegendPosition.top,
                  orientation: LegendItemOrientation.vertical,
                  textStyle: AppFonts.medium12(),
                  alignment: ChartAlignment.near,
                  iconHeight: 10.h,
                  iconWidth: 10.h,
                  itemPadding: 8.w,
                  overflowMode: LegendItemOverflowMode.wrap,
                ),
                primaryXAxis: const NumericAxis(
                  isVisible: false,
                  majorGridLines: MajorGridLines(
                    width: 0.5,
                    color: Colors.white24,
                  ),
                ),
                primaryYAxis: const NumericAxis(
                  isVisible: false,
                  majorGridLines: MajorGridLines(
                    width: 0.5,
                    color: Colors.white24,
                  ),
                ),
                series: [
                  AreaSeries<_GrowthData, int>(
                    name: 'Content creator using ZoomBoom AI',
                    color: AppColors.cyan.withValues(alpha: 0.3),
                    borderColor: Colors.cyanAccent,
                    dataSource: zoomBoomData,
                    xValueMapper: (_GrowthData data, _) => data.day,
                    yValueMapper: (_GrowthData data, _) => data.value,
                  ),
                  AreaSeries<_GrowthData, int>(
                    name: 'Average Content Creator',
                    color: AppColors.redBase.withValues(alpha: 0.3),
                    borderColor: Colors.redAccent,
                    dataSource: averageData,
                    xValueMapper: (_GrowthData data, _) => data.day,
                    yValueMapper: (_GrowthData data, _) => data.value,
                  ),
                ],
              ),
            ),
            SizedBox(height: 16.h),
            Text(
              'On average, ZoomBoom users experience this level of view growth. See how we can help you achieve similar results.',
              style: AppFonts.medium12(
                color: AppColors.darkGrey,
              ).copyWith(height: 1.4, letterSpacing: 0.1),
              textAlign: TextAlign.center,
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}

class _GrowthData {
  final int day;
  final double value;
  _GrowthData(this.day, this.value);
}
