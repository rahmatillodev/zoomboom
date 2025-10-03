import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:zoom_boom/core/theme/colors.dart';
import 'package:zoom_boom/core/theme/fonts.dart';

class CustomVerticalStepperWidget extends StatefulWidget {
  const CustomVerticalStepperWidget({super.key});

  @override
  State<CustomVerticalStepperWidget> createState() => _CustomVerticalStepperWidgetState();
}

const months = [
  'January',
  'February',
  'March',
  'April',
  'May',
  'June',
  'July',
  'August',
  'September',
  'October',
  'November',
  'December'
];
final after3Days = DateTime.now().add(const Duration(days: 3));

final monthName = months[after3Days.month - 1];
final day = after3Days.day;

final formatted = '$monthName $day';

class _CustomVerticalStepperWidgetState extends State<CustomVerticalStepperWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _glowAnimation;
  late Animation<double> _opacityAnimation;

  final List<_StepData> steps = [
    const _StepData(
      isCompleted: true,
      icon: LucideIcons.check,
      title: 'Install the app',
      subtitle: 'You successfully passed the onboarding flow',
      isCurrent: false,
    ),
    const _StepData(
      isCompleted: false,
      icon: LucideIcons.lockOpen,
      title: 'Today: Get Instant Access',
      subtitle: 'Stop guesswork & GO VIRAL',
      isCurrent: true,
    ),
    const _StepData(
      isCompleted: false,
      icon: LucideIcons.bell,
      title: 'Day2: Trial Reminder',
      subtitle: 'We’ll send you an email/notification. \nCancel anytime in just 15 seconds.',
      isCurrent: false,
    ),
    _StepData(
      isCompleted: false,
      icon: LucideIcons.star,
      title: 'Day3: Plan gets started',
      subtitle: 'Your subscription will start on $formatted',
      isCurrent: false,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 2),
      vsync: this,
    )..repeat();

    _glowAnimation = Tween<double>(
      begin: 0,
      end: 20.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.linear));

    _opacityAnimation = Tween<double>(
      begin: 1.0,
      end: 0.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(steps.length, (index) {
        final step = steps[index];
        final isLast = index == steps.length - 1;

        return _buildStep(context, step: step, isLast: isLast);
      }),
    );
  }

  Widget _buildStep(
    BuildContext context, {
    required _StepData step,
    required bool isLast,
  }) {
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              if (step.isCurrent)
                AnimatedBuilder(
                  animation: _controller,
                  builder: (context, child) {
                    return Container(
                      width: 38.w,
                      height: 38.h,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.lightGreen,
                        border: Border.all(
                          color: AppColors.white.withValues(alpha: 0.2),
                          width: 1.5,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.lightGreen.withValues(
                              alpha: _opacityAnimation.value * 0.5,
                            ),
                            spreadRadius: _glowAnimation.value,
                          ),
                        ],
                      ),
                      child: Icon(
                        step.icon,
                        size: 24.sp,
                        color: AppColors.black,
                      ),
                    );
                  },
                )
              else
                Container(
                  width: 38.w,
                  height: 38.h,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: step.isCompleted ? AppColors.lightGreen : AppColors.white,
                    border: Border.all(
                      color: AppColors.white.withValues(alpha: 0.2),
                      width: 1.5,
                    ),
                  ),
                  child: Icon(
                    step.icon,
                    size: 24.sp,
                    color: AppColors.black,
                  ),
                ),
              if (!isLast)
                Container(
                  width: 7.w,
                  height: _estimateHeight(step.subtitle),
                  color: step.isCompleted ? AppColors.lightGreen : AppColors.white,
                ),
            ],
          ),
          SizedBox(width: 12.w),
          Expanded(
            child: ClipRect(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    step.title,
                    style: step.isCompleted
                        ? AppFonts.semibold18(
                            color: AppColors.lightGreen,
                            decoration: TextDecoration.lineThrough,
                            decorationColor: AppColors.lightGreen,
                          )
                        : AppFonts.bold18(),
                  ),
                  4.verticalSpace,
                  Text(
                    step.subtitle,
                    style: AppFonts.semibold12(color: AppColors.darkGrey),
                  ),
                  12.verticalSpace,
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  double _estimateHeight(String subtitle) {
    final lineCount = '\n'.allMatches(subtitle).length + 1;
    final lineHeight = 30.h;
    return (lineCount * lineHeight).clamp(38.h, 120.h);
  }
}

class _StepData {
  final bool isCompleted;
  final IconData icon;
  final String title;
  final String subtitle;
  final bool isCurrent;

  const _StepData({
    required this.isCompleted,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.isCurrent,
  });
}
