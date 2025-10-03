import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:zoom_boom/core/navigation/routes.dart';
import 'package:zoom_boom/core/theme/colors.dart';
import 'package:zoom_boom/core/theme/fonts.dart';

class ConfirmActionModal extends StatelessWidget {
  final String title;
  final String description;
  final String confirmText;
  final VoidCallback onConfirm;

  const ConfirmActionModal({
    required this.title,
    required this.description,
    required this.confirmText,
    required this.onConfirm,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoAlertDialog(
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(title, style: AppFonts.bold20()),
          12.verticalSpace,
          Text(
            description,
            style: AppFonts.regular16(),
            textAlign: TextAlign.center,
          ),
          24.verticalSpace,
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              CupertinoButton(
                child: Text('Cancel', style: AppFonts.medium14()),
                onPressed: () => context.popRoute<void>(),
              ),
              12.horizontalSpace,
              CupertinoButton(
                color: AppColors.dangerBase,
                onPressed: () {
                  context.popRoute<void>();
                  onConfirm();
                },
                child: Text(
                  confirmText,
                  style: AppFonts.medium14(),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
