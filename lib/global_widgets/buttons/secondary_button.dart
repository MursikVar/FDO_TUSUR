import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tusur_fdo/global_utils/project_colors.dart';
import 'package:tusur_fdo/global_widgets/project_text.dart';

class SecondaryButton extends StatelessWidget {
  final Function()? onPressed;
  final String text;
  final bool isSmall;

  SecondaryButton({
    required this.onPressed,
    required this.text,
    this.isSmall = true,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: this.onPressed,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.transparent,
          border: Border.all(
            color: ProjectColors.blue,
            width: 1.w
          ),
          borderRadius: BorderRadius.circular(6.w),
        ),
        width: this.isSmall ? 320.w : 345.w,
        height: 55.w,
        child: Center(
          child: ProjectText(
            text: this.text,
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: ProjectColors.blue,
          ),
        ),
      ),
    );
  }
}
