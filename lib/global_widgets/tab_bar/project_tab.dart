import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tusur_fdo/global_utils/project_colors.dart';
import 'package:tusur_fdo/global_widgets/project_text.dart';

class ProjectTab extends StatefulWidget {
  final double left;
  final double right;
  final String text;
  final int? index;
  final int? curSem;
  final int? ctrlIndex;

  const ProjectTab(
      {Key? key, required this.text, this.left = 7, this.right = 7, this.index, this.curSem, this.ctrlIndex})
      : super(key: key);

  @override
  State<ProjectTab> createState() => _ProjectTabState();
}

class _ProjectTabState extends State<ProjectTab> {



  @override
  Widget build(BuildContext context) {
    if (widget.index != null) {
      return Container(
          margin: EdgeInsets.fromLTRB(widget.left.w, 10.w, widget.right.w, 10.w),
          child: ProjectText(
            text: widget.text,
            fontSize: 16,
            fontWeight: FontWeight.w500,
            color: widget.ctrlIndex == widget.index
                ? ProjectColors.blue
                : widget.curSem! <= widget.index!
                    ? ProjectColors.tabsText
                    : Colors.black,
          ),
        );

    } else {
      log("Зашло во второй иф ");
      return Container(
        margin: EdgeInsets.fromLTRB(widget.left.w, 10.w, widget.right.w, 10.w),
        child: ProjectText(
          text: widget.text,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      );
    }
    // Color? color = null;
    // if (isSelect != null && isPast != null) {
    //   if (isSelect!) {
    //     color = ProjectColors.blue;
    //   } else if(isPast!){
    //     color = ProjectColors.tabsText;
    //   } else{
    //     color = Colors.black;
    //   }
    // }
  }
}
