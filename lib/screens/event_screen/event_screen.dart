import 'dart:developer';

// import 'package:appmetrica_plugin/appmetrica_plugin.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tusur_fdo/global_widgets/error_widget.dart';
import 'package:tusur_fdo/global_widgets/project_appbar.dart';
import 'package:tusur_fdo/global_widgets/tab_bar/project_tab.dart';
import 'package:tusur_fdo/global_widgets/tab_bar/project_tab_bar.dart';
import 'package:tusur_fdo/screens/event_screen/widgets/exam_list.dart';
import 'package:tusur_fdo/screens/event_screen/widgets/news_list.dart';
import 'package:tusur_fdo/screens/event_screen/widgets/notification_list.dart';
import 'package:tusur_fdo/screens/event_screen/widgets/webinar_list.dart';

import 'cubit/event_screen_cubit.dart';
import 'cubit/event_screen_state.dart';

class EventScreen extends StatefulWidget {
   late int initialIndex;
   EventScreen({required this.initialIndex});

  @override
  State<EventScreen> createState() => _EventScreenState();
}

class _EventScreenState extends State<EventScreen>  with TickerProviderStateMixin{
 late  TabController controller;

  @override
  void initState() {
   controller = TabController(length: 4, vsync: this , initialIndex: widget.initialIndex);
    super.initState();
    controller.addListener(() {
      if (controller.index == 0) {
        // log(controller.index.toString(), name: "INDEX");
        // AppMetrica.reportEvent('Новости');
      } else if (controller.index == 1) {
        // AppMetrica.reportEvent('Вебинары');
      } else if (controller.index == 2) {
        // AppMetrica.reportEvent('Уведомления');
      } else if (controller.index == 3) {
        // AppMetrica.reportEvent('Сессии');
      }
    });
  }
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: ProjectAppbar(
          title: "События",
          isLeading: false,
          tabBar: ProjectTabBar(
            controller: controller,
            tabs: const [
              ProjectTab(text: 'Новости', left: 15, right: 6,),
              ProjectTab(text: 'Вебинары', left: 7, right: 7,),
              ProjectTab(text: 'Уведомления', left: 6, right: 7,),
              ProjectTab(text: 'Сессия', left: 7, right: 13,),
            ],
          ),
        ),
        body: BlocBuilder<EventScreenCubit, EventScreenState>(
            builder: (context, state) {
          if (state is EventScreenLoadingState) {
            BlocProvider.of<EventScreenCubit>(context).getData();
            return const Center(child: CupertinoActivityIndicator());
          }
          if (state is EventScreenNoInternetState){

            return Center(child: ProjectErrorWidget(callback: (){
              BlocProvider.of<EventScreenCubit>(context).emit(EventScreenLoadingState());
            }, text: "Отсутвует подключение к интернету"),);
          }
          if(state is EventScreenErrorState){
            return Center(child: ProjectErrorWidget(callback: (){
              BlocProvider.of<EventScreenCubit>(context).emit(EventScreenLoadingState());
            }, text: "Произошла ошибка, попробуйте повторить позже"),);
          }
          if(state is EventScreenLoadedState){
            return TabBarView(
              controller: controller,
                children: [
                  NewsList(list: state.model.news!, urlNews: state.urlNews,),
                  WebinarList(list: state.model.webinars!,),
                  NotificationList(list: state.model.notifications!),
                  ExamList(list: state.model.sessions!)
                ]);
          }
          return Container();
        },
          ),
      ),
    );
  }
}
