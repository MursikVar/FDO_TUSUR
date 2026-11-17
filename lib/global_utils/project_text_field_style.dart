import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tusur_fdo/global_utils/project_colors.dart';
import 'package:tusur_fdo/global_utils/project_icons.dart';

class ProjectTextFieldStyle{
  static InputDecoration style({required String label}) {
    return InputDecoration(
      fillColor: const Color.fromRGBO(245, 245, 245, 1),
      filled: true,
      contentPadding: EdgeInsets.only(
        top: 16.w,
        left: 23.w,
        right: 13.w,
        bottom: 16.w,
      ),
      labelText: label,
      alignLabelWithHint: true,
      labelStyle: TextStyle(
        fontSize: 18.w,
        fontWeight: FontWeight.w500,
        color: ProjectColors.tabsText,
      ),
      errorStyle: const TextStyle(
        color: Colors.transparent,
        fontSize: 0,
        height: 0,
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(5.w),
        borderSide: BorderSide(
            color: ProjectColors.red,
            width: 1.w),
      ),
      errorText: null,
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(5.w),
        borderSide: BorderSide(
            color: ProjectColors.red,
            width: 1.w),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(5.w),
        borderSide: BorderSide(
            color: const Color.fromRGBO(245, 245, 245, 1),
            width: 1.w),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(5.w),
        borderSide: BorderSide(
            color: const Color.fromRGBO(245, 245, 245, 1),
            width: 1.w),
      ),
    );
  }
}