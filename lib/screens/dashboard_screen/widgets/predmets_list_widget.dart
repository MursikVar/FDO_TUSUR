import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';
import 'package:tusur_fdo/global_utils/project_const.dart';
import 'package:tusur_fdo/main.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tusur_fdo/models/all_time_progress_model.dart';
import 'package:tusur_fdo/models/current_progress_model.dart';
import 'package:tusur_fdo/screens/dashboard_screen/cubit/bottom_sheet_cubit/bottom_sheet_widget_cubit.dart';
import 'package:tusur_fdo/screens/dashboard_screen/widgets/predmet_widget.dart';

import 'app_bar_sheet.dart';

class PredmetsListWidget extends StatefulWidget {
  late bool toEvent;
  late CurrentProgressModel predmetsList;
  late bool closed;
  late AllTimeProgressModel allTime;
  late int sem;

  PredmetsListWidget(
      {required this.toEvent,
      required this.predmetsList,
      required this.closed,
      required this.allTime,
      required this.sem});

  @override
  _PredmetsListWidgetState createState() => _PredmetsListWidgetState();
}

class _PredmetsListWidgetState extends State<PredmetsListWidget> {
  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          child: ListView(
              controller: globalScroll,
              padding: EdgeInsets.symmetric(horizontal: 15.w),
              physics: NeverScrollableScrollPhysics(),
              children: predmetsGenerate()),
        ),
        AppBarSheet(
          text: "Прогресс ${widget.sem}-го семестра",
          callback: () {
            if (widget.closed) {
              GetStorage().write(ProjectConsts.REVERSE_ANIMATION, true);
            } else {
              if (widget.toEvent == false) {
                BlocProvider.of<BottomSheetWidgetCubit>(context)
                    .setSemestState(widget.allTime, true);
              } else {
                BlocProvider.of<BottomSheetWidgetCubit>(context)
                    .setEventState();
              }
            }
          },
        ),
      ],
    );
  }

  List<Widget> predmetsGenerate() {
    List<Widget> predmets = [
      SizedBox(
        height: 50.w,
      )
    ];
    log(widget.predmetsList.disciplineAgree!.length.toString(),
        name: "Список сданного");
    log(widget.predmetsList.disciplineDegree!.length.toString(),
        name: "Список не сданного");
    if (widget.predmetsList.disciplineAgree != null) {
      widget.predmetsList.disciplineAgree!.forEach((element) {
        predmets.add(PredmetWidget(predName: element!, isDebt: false));
      });
    }
    if (widget.predmetsList.disciplineDegree != null) {
      widget.predmetsList.disciplineDegree!.forEach((element) {
        predmets.add(PredmetWidget(predName: element!, isDebt: true));
      });
    }

    return predmets;
  }
}
