import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tusur_fdo/global_utils/project_colors.dart';
import 'package:tusur_fdo/global_widgets/project_text.dart';

class PrimaryButton extends StatelessWidget {
  final Function()? onPressed;
  final String text;
  final bool isSmall;
  final String keyStr;
  PrimaryButton(
      {required this.onPressed, required this.text, this.isSmall = true,  this.keyStr = ""  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      key: Key(keyStr),
      behavior: HitTestBehavior.translucent,
      onTap: this.onPressed,
      child: Container(
        decoration: BoxDecoration(
          color: ProjectColors.blue,
          borderRadius: BorderRadius.circular(6.w),
        ),
        width: this.isSmall ? 320.w : 345.w,
        height: 55.w,
        child: Center(
          child: ProjectText(
            text: this.text,
            fontSize: 18,
            fontWeight: FontWeight.w600,
            color: ProjectColors.white,
          ),
        ),
      ),
    );
  }
}
