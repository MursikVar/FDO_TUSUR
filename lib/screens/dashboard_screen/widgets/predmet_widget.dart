import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:tusur_fdo/global_utils/project_colors.dart';
import 'package:tusur_fdo/global_utils/project_icons.dart';
import 'package:tusur_fdo/global_widgets/project_text.dart';

class PredmetWidget extends StatefulWidget {
  late String predName;
  late bool isDebt;

  PredmetWidget({required this.predName,  required this.isDebt});

  @override
  _PredmetWidgetState createState() => _PredmetWidgetState();
}

class _PredmetWidgetState extends State<PredmetWidget> {
  //Параметры верстки
  double textSize = 14;
  double horPad = 15.w;
  double radius = 10.w;
  double width = 345.w;
  double height = 49.w;
  double textWidth = 281.w;
  double bottomMargin = 10.w;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: (){},
      child: Container(
        width: width,
        margin: EdgeInsets.only(bottom: bottomMargin),
        padding: EdgeInsets.all(horPad),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(radius),
          color: ProjectColors.white,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              width: textWidth,
              child: ProjectText(text: "${widget.predName}",
                  fontSize: textSize,
                  fontWeight: FontWeight.w600,
                  color: ProjectColors.headerText,),

            ),
            SvgPicture.asset(
              widget.isDebt ?    ProjectIcons.close : ProjectIcons.check,
              height: 22.w,
              width: 22.w,
              color: widget.isDebt ? ProjectColors.red : ProjectColors.green,
            ),

          ],
        ),
      ),
    );
  }
}
