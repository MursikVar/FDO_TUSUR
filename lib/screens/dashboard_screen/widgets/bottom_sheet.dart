import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tusur_fdo/global_utils/nav_bar_cubit/nav_bar_cubit.dart';
import 'package:tusur_fdo/global_utils/project_colors.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tusur_fdo/global_utils/project_icons.dart';
import 'package:tusur_fdo/models/dashboard_model.dart';
import 'package:tusur_fdo/screens/dashboard_screen/cubit/bottom_sheet_cubit/bottom_sheet_widget_cubit.dart';
import 'package:tusur_fdo/screens/dashboard_screen/cubit/bottom_sheet_cubit/bottom_sheet_widget_state.dart';
import 'package:tusur_fdo/screens/dashboard_screen/widgets/event_list_widget.dart';
import 'package:tusur_fdo/screens/dashboard_screen/widgets/notification_widget.dart';
import 'package:tusur_fdo/screens/dashboard_screen/widgets/predmets_list_widget.dart';
import 'package:tusur_fdo/screens/dashboard_screen/widgets/semestrs_list_widget.dart';

class BottomSheetWidget extends StatefulWidget {
  late DashboardModel model;
  late AnimationController controller;
  BottomSheetWidget({required this.model});

  @override
  _BottomSheetWidgetState createState() => _BottomSheetWidgetState();
}

class _BottomSheetWidgetState extends State<BottomSheetWidget> {
  double rad20 = 20.r;
  double topPad = 19.w;
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        // width: Get.width ,
        // padding: EdgeInsets.only(top: topPad),
        decoration: BoxDecoration(
          color: ProjectColors.background,
          borderRadius: BorderRadius.only(
              topLeft: Radius.circular(rad20),
              topRight: Radius.circular(rad20)),
        ),
        child: BlocBuilder<BottomSheetWidgetCubit, BottomSheetWidgetState>(
          builder: (context, state) {
            if (state is EventBottomSheetWidgetState) {
              return EventsListWidget(model: widget.model);
            }
            if (state is PredmetsBottomSheetWidgetState) {
              return PredmetsListWidget(
                  toEvent: state.toEvent,
                  predmetsList: state.predmetsList,
                  closed: state.closed,
                  allTime: state.semesters,
                  sem: state.sem);
            }
            if (state is SemestrBottomSheetWidgetState) {
              return SemestrsListWidget(
                semesters: state.semestersList,
                closed: state.closed,
              );
            }
            return Center(
              child: CupertinoActivityIndicator(),
            );
          },
        )

        // ),
        );
  }

  List<Widget> generatorNotification() {
    List<Widget> widgets = [];
    widgets.add(SizedBox(
      height: 19.w,
    ));
    if (widget.model.notification != null) {
      widgets.add(NotificationWidget(
        title: "Уведомления",
        description: widget.model.notification!.body!,
        asset: ProjectIcons.notifications,
        onTap: () {
          BlocProvider.of<NavBarCubit>(context).setNotifyState(2);
        },
        isNotif: true,
      ));
    }
    if (widget.model.session != null) {
      widgets.add(NotificationWidget(
          title: "Сессия",
          description: widget.model.session!,
          asset: ProjectIcons.studyPlan,
          isNotif: false,
          onTap: () {}));
    }
    return widgets;
  }
}
