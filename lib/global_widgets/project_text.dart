import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class ProjectText extends StatelessWidget {
  final String text;
  final double? height;
  final double? letterSpacing;
  final Color? color;
  final TextAlign textALign;
  final double fontSize;
  final FontWeight fontWeight;
  ProjectText(
      {required this.text,
        this.height,
        this.fontWeight = FontWeight.w500,
        this.color,
        this.letterSpacing,
        this.textALign  = TextAlign.left,
        this.fontSize = 12.0});

  @override
  Widget build(BuildContext context) {
    return Text(
      this.text,
      //textScaleFactor: 1.0,
      style: TextStyle(
        fontFamily: "AvenirNext",
        fontWeight: fontWeight,
        height: this.height,
        color: this.color,
        letterSpacing: this.letterSpacing,
        fontSize: fontSize.w,
      ),
      textAlign: this.textALign,
    );
  }
}
