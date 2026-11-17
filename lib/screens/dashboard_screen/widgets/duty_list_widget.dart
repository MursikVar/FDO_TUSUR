import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tusur_fdo/global_utils/project_colors.dart';
import 'package:tusur_fdo/global_utils/project_icons.dart';
import 'package:tusur_fdo/global_utils/singletons/discipline_history_st.dart';
import 'package:tusur_fdo/global_widgets/project_text.dart';
import 'package:tusur_fdo/models/sdudutylist_model.dart';
import 'package:tusur_fdo/screens/dashboard_screen/widgets/duty_widget.dart';
import 'package:tusur_fdo/screens/dashboard_screen/widgets/history_widget.dart';

class DutyListWidget extends StatefulWidget {
  bool? isActiv = false;
  List<EduDutyListModel?>? eduDutyListModel;

  DutyListWidget({this.isActiv, this.eduDutyListModel}) {}

  @override
  _DutyListWidgetState createState() => _DutyListWidgetState();
}

class _DutyListWidgetState extends State<DutyListWidget> {
  double width = 345.w;
  double pad = 12.w;
  double pictureRightPad = 12.w;
  double textPad = 8.w;
  double mardin = 10.w;
  double textPadRight = 30.w;
  double radius = 10.w;
  String dytuTitle = "Список долгов";
  String activTitle = "Последняя Активность";

  @override
  Widget build(BuildContext context) {
    return Container(
        width: width,
        padding: EdgeInsets.all(pad),
        margin: EdgeInsets.only(bottom: mardin),
        decoration: BoxDecoration(
            color: ProjectColors.white,
            borderRadius: BorderRadius.circular(radius)),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  widget.isActiv! ? ProjectIcons.touch : ProjectIcons.duty,
                  color:
                  widget.isActiv! ? ProjectColors.blue : ProjectColors.red,
                ),
                SizedBox(
                  width: pictureRightPad,
                ),
                ProjectText(
                  text: widget.isActiv! ? activTitle : dytuTitle,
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
                Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children:  widget.isActiv! ? generateActivList() : generateDutyList(),
                )
              ],
            )
          ],
        ));
  }

  List<Widget> generateDutyList() {
    List<Widget> widgets = [];
    if (widget.eduDutyListModel != null) {
      for (int i = 0; i < widget.eduDutyListModel!.length; i++) {
        widgets.add(DutyWidget(name: widget.eduDutyListModel![i]!.name!,
            semester: widget.eduDutyListModel![i]!.semester!,
          index:  widget.eduDutyListModel![i]!.index!,));
        if (i < widget.eduDutyListModel!.length - 1) {
          widgets.add(Container(
            color: ProjectColors.background, height: 2.w, width: 280.w,));
        }
      }
    }
    return widgets;
  }

  List<Widget> generateActivList() {
    List<Widget> widgets = [];
    if (DisciplineHistoryST.instance.history.isNotEmpty){
      for(int i = 0; i< DisciplineHistoryST.instance.history.length; i++){
        widgets.add(
          HistoryWidget(name: DisciplineHistoryST.instance.history[i], index: DisciplineHistoryST.instance.initialIndex[i] ,)
        );
        if (i < DisciplineHistoryST.instance.history.length-1){
          widgets.add(Container(color: ProjectColors.background, height: 2.w, width: 280.w,));
        }
      }
    }
    return widgets;
  }

}
