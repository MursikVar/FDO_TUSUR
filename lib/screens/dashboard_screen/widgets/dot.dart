import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tusur_fdo/global_utils/project_colors.dart';

class DotWidget extends StatefulWidget {
  late int dotIndex;
  late int index;

  DotWidget({required this.dotIndex, required this.index});

  @override
  _DotWidgetState createState() => _DotWidgetState();
}

class _DotWidgetState extends State<DotWidget> {
  double size8h = 8.h;
  double size8w = 8.w;

  @override
  Widget build(BuildContext context) {
    return Container(
        height: size8h,
        width: size8w,
        decoration: BoxDecoration(
            color: widget.index == widget.dotIndex
                ? ProjectColors.white
                : ProjectColors.darkBlue,
            shape: BoxShape.circle));
  }
}
