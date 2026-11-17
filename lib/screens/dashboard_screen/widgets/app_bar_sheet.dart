import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:tusur_fdo/global_utils/project_colors.dart';
import 'package:tusur_fdo/global_utils/project_icons.dart';
import 'package:tusur_fdo/global_widgets/project_text.dart';

class AppBarSheet extends StatefulWidget {
  late String text;
 late  VoidCallback callback;
  AppBarSheet({required this.text,  required this.callback});

  @override
  _AppBarSheetState createState() => _AppBarSheetState();
}

class _AppBarSheetState extends State<AppBarSheet> {
  double bottomPad = 12.33.w;
  double rightPad = 55.33.w;
  double arrowSize = 32.w;
  double titleSize = 18;
  double height = 50.w;
  double radius = 20.w;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: bottomPad),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
            topRight: Radius.circular(radius),
            topLeft: Radius.circular(radius)),
        color: ProjectColors.background,
      ),
      height: height,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          GestureDetector(
            onTap: widget.callback,
            behavior: HitTestBehavior.translucent,
            child: SvgPicture.asset(
              ProjectIcons.arrowLeft,
              height: 32.w,
              width: 32.w,
            ),
          ),
          SizedBox(
            width: rightPad,
          ),
          ProjectText(
              fontWeight: FontWeight.w600,
              fontSize: titleSize,
              text: widget.text)
        ],
      ),
    );
  }
}
