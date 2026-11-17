import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tusur_fdo/global_utils/project_colors.dart';
import 'package:tusur_fdo/global_widgets/project_text.dart';
import 'package:tusur_fdo/models/all_time_progress_model.dart';
import 'package:tusur_fdo/models/current_progress_model.dart';
import 'package:tusur_fdo/screens/dashboard_screen/cubit/bottom_sheet_cubit/bottom_sheet_widget_cubit.dart';

class SemestrWidget extends StatefulWidget {
  late CurrentProgressModel model;
  late AllTimeProgressModel allTime;
  late bool closed;
  SemestrWidget(
      {required this.model, required this.allTime, required this.closed});

  @override
  _SemestrWidgetState createState() => _SemestrWidgetState();
}

class _SemestrWidgetState extends State<SemestrWidget> {
  //Параметры верстки
  double textSize = 14;
  double horPad = 15.w;
  double radius = 10.w;
  double width = 345.w;
  double height = 49.w;
  double margin = 10.w;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: () {
        log(widget.closed.toString(), name: "SEMESTR");
        BlocProvider.of<BottomSheetWidgetCubit>(context).setPredmetsState(
            progressModel: widget.model,
            toEvent: false,
            semesters: widget.allTime,
            closed: false,
            sem: widget.model.semester! // <--- добавили !
            );
      },
      child: Container(
        width: width,
        height: height,
        margin: EdgeInsets.only(bottom: margin),
        padding: EdgeInsets.all(horPad),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(radius),
          color: ProjectColors.white,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ProjectText(
              text: "Семестр ${widget.model.semester}",
              fontSize: textSize,
              fontWeight: FontWeight.w600,
              color: ProjectColors.headerText,
            ),
            ProjectText(
              text: "${widget.model.progress}%",
              fontWeight: FontWeight.w500,
              fontSize: textSize,
              color: widget.model.progress == 100
                  ? ProjectColors.green
                  : ProjectColors.headerText,
            ),
          ],
        ),
      ),
    );
  }
}
