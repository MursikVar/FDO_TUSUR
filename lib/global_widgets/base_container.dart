import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tusur_fdo/global_utils/project_colors.dart';

class BaseContainer extends StatelessWidget {
  final Widget child;
  final Color color;

  BaseContainer({
    required this.child,
    this.color = ProjectColors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 345.w,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.w),
        color: this.color,
      ),
      child: this.child,
    );
  }
}
