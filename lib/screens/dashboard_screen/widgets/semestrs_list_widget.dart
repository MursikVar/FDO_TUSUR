import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';
import 'package:tusur_fdo/global_utils/project_const.dart';
import 'package:tusur_fdo/models/all_time_progress_model.dart';
import 'package:tusur_fdo/screens/dashboard_screen/cubit/bottom_sheet_cubit/bottom_sheet_widget_cubit.dart';
import 'package:tusur_fdo/screens/dashboard_screen/widgets/app_bar_sheet.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tusur_fdo/screens/dashboard_screen/widgets/semestr.dart';
import '../../../main.dart';


class SemestrsListWidget extends StatefulWidget {
  late bool closed;
  late AllTimeProgressModel semesters;
  SemestrsListWidget({required this.semesters, required this.closed});
  @override
  _SemestrsListWidgetState createState() => _SemestrsListWidgetState();
}

class _SemestrsListWidgetState extends State<SemestrsListWidget> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          child: ListView(
              controller: globalScroll,
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              physics: NeverScrollableScrollPhysics(),
              children: generateSemestrs()),
        ),
        AppBarSheet(
          text: "Прогресс за все время",
          callback: () {

            log(widget.closed.toString(), name:"SEMESTR_LIST");
            if (widget.closed){
              GetStorage().write(ProjectConsts.REVERSE_ANIMATION, true);
              BlocProvider.of<BottomSheetWidgetCubit>(context).setEventState();
            }
            else {
              BlocProvider.of<BottomSheetWidgetCubit>(context).setEventState();
            }
          },
        ),
      ],
    );;
  }

  List<Widget> generateSemestrs(){
    List<Widget> semestersList = [SizedBox(height:50.w)];
    if (widget.semesters.semesters !=null) {
      widget.semesters.semesters!.forEach((element) {
        semestersList.add(
          SemestrWidget(model: element!, allTime: widget.semesters, closed: widget.closed)
        );
      });
    }

    return semestersList;
  }

}
