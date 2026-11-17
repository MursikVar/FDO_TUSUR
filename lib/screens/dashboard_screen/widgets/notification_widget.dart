import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:tusur_fdo/global_utils/project_colors.dart';
import 'package:tusur_fdo/global_widgets/project_text.dart';

class NotificationWidget extends StatefulWidget {
  late bool isNotif;
  late String asset;
  late String title;
  late String description;
  late VoidCallback onTap;

  NotificationWidget(
      {required this.isNotif,
      required this.asset,
      required this.title,
      required this.description,
      required this.onTap});

  @override
  _NotificationWidgetState createState() => _NotificationWidgetState();
}

class _NotificationWidgetState extends State<NotificationWidget> {
  //Параметры вертски
  double width = 345.w;
  double pad = 12.w;
  double pictureRightPad = 12.w;
  double textPad = 8.w;
  double mardin = 10.w;
  double textPadRight = 30.w;
  double radius = 10.w;
  @override
  void initState() {
    log(widget.isNotif.toString(), name: "Тип нотиф");
    log(widget.title, name: " Титл нотф");
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
          width: width,
          padding: EdgeInsets.all(pad),
          margin: EdgeInsets.only(bottom: mardin),
          decoration: BoxDecoration(
              color: widget.isNotif
                  ? ProjectColors.nofBackground
                  : ProjectColors.white,
              borderRadius: BorderRadius.circular(radius)),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SvgPicture.asset(
                    widget.asset,
                    color: widget.isNotif == true
                        ? ProjectColors.nofIcon
                        : ProjectColors.blue,
                  ),
                  SizedBox(
                    width: pictureRightPad,
                  ),
                  ProjectText(
                    text: widget.title,
                    color: ProjectColors.titleBlack,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ],
              ),
              SizedBox(
                height: textPad,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  SizedBox(
                    width: textPadRight,
                  ),
                  Flexible(
                    child: ProjectText(
                      text: widget.description,
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: ProjectColors.descBlack,
                      height: 1.5,
                    ),
                  )
                ],
              )
            ],
          )),
    );
  }
}
