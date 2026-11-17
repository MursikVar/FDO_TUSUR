import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tusur_fdo/global_utils/nav_bar_cubit/nav_bar_cubit.dart';
import 'package:tusur_fdo/global_utils/project_icons.dart';
import 'package:tusur_fdo/global_utils/singletons/discipline_history_st.dart';
import 'package:tusur_fdo/main.dart';
import 'package:tusur_fdo/models/dashboard_model.dart';
import 'package:tusur_fdo/screens/dashboard_screen/widgets/duty_list_widget.dart';
import 'package:tusur_fdo/screens/dashboard_screen/widgets/notification_widget.dart';

class EventsListWidget extends StatefulWidget {
  late DashboardModel model;

  EventsListWidget({required this.model});

  @override
  _EventsListWidgetState createState() => _EventsListWidgetState();
}

class _EventsListWidgetState extends State<EventsListWidget> {
  @override
  Widget build(BuildContext context) {
    return ListView(
        controller: globalScroll,
        padding: EdgeInsets.symmetric(horizontal: 15.w),
        physics: NeverScrollableScrollPhysics(),
        children: generatorNotification());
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
        isNotif: true,
        onTap: () {
          BlocProvider.of<NavBarCubit>(context).setNotifyState(2);
        },
      ));
    }
    if (widget.model.session != null) {
      widgets.add(NotificationWidget(
        title: "Сессия",
        description: widget.model.session!,
        asset: ProjectIcons.studyPlan,
        isNotif: false,
        onTap: () {},
      ));
    }
    if (widget.model.payDuty != null) {
      widgets.add(NotificationWidget(
          asset: ProjectIcons.payment,
          isNotif: false,
          title: "Задолженности",
          description: widget.model.payDuty.toString(),
          onTap: () {
            BlocProvider.of<NavBarCubit>(context).setCurrenState(3, 0);
          }));
    }
    if (widget.model.event != null) {
      widgets.add(NotificationWidget(
          asset: ProjectIcons.event,
          isNotif: false,
          title: "Событие",
          description: widget.model.event.toString(),
          onTap: () {
            BlocProvider.of<NavBarCubit>(context).setNotifyState(0);
          }));
    }

    if (widget.model.eduDutyList!.isNotEmpty) {
      log(widget.model.eduDutyList.toString(), name: "Список долгов");
      widgets.add(DutyListWidget(
        isActiv: false,
        eduDutyListModel: widget.model.eduDutyList,
      ));
    }
    if (DisciplineHistoryST.instance.history.isNotEmpty) {
      widgets.add(DutyListWidget(
        isActiv: true,
      ));
    }

    return widgets;
  }
}
