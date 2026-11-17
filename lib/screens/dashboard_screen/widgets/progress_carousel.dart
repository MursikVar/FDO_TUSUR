// import 'package:appmetrica_plugin/appmetrica_plugin.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_storage/get_storage.dart';
import 'package:tusur_fdo/global_utils/project_const.dart';
import 'package:tusur_fdo/models/dashboard_model.dart';
import 'package:tusur_fdo/screens/dashboard_screen/cubit/bottom_sheet_cubit/bottom_sheet_widget_cubit.dart';
import 'package:tusur_fdo/screens/dashboard_screen/widgets/progress_widget.dart';

import 'dot.dart';

class ProgressCarousel extends StatefulWidget {
  late DashboardModel model;

  ProgressCarousel({required this.model});

  @override
  _ProgressCarouselState createState() => _ProgressCarouselState();
}

class _ProgressCarouselState extends State<ProgressCarousel> {
  double size16w = 16.w;
  double size14h = 14.h;
  double size3w = 3.w;
  int curIndex = 0;

  @override
  Widget build(BuildContext context) {
    //А зачем контейнер?
    return Container(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          CarouselSlider(
              items: [
                if (widget.model.currentProgress == null) ...[
                  ProgressWidget(
                    title: "Прогресс за все время",
                    progress: widget.model.allTimeProgress == null
                        ? 0
                        : widget.model.allTimeProgress!.progress!,
                    callback: () {
                      // AppMetrica.reportEvent('Прогресс за все время');
                      //Если экран пусто, то проиграть анимацию
                      if (widget.model.statusScreen == false) {
                        GetStorage().write("ANIMATIN", true);
                        BlocProvider.of<BottomSheetWidgetCubit>(context)
                            .setSemestState(
                                widget.model.allTimeProgress!, true);
                      } else {
                        BlocProvider.of<BottomSheetWidgetCubit>(context)
                            .setSemestState(
                                widget.model.allTimeProgress!, false);
                      }
                    },
                  ),
                ] else ...[
                  ProgressWidget(
                    title:
                        "Прогресс ${widget.model.currentProgress!.semester.toString()}-го семестра",
                    progress: widget.model.currentProgress!.progress!,
                    callback: () async {
                      // AppMetrica.reportEvent('Прогресс за семестр');
                      //Если экран пусто, то проиграть анимацию
                      if (widget.model.statusScreen == false) {
                        //Проигрывает наимацию боттом щита
                        GetStorage().write("ANIMATIN", true);
                        BlocProvider.of<BottomSheetWidgetCubit>(context)
                            .setPredmetsState(
                                toEvent: false,
                                progressModel: widget
                                    .model.currentProgress!, // <--- добавили !
                                closed: true,
                                semesters: widget
                                    .model.allTimeProgress!, // <--- добавили !
                                sem: widget.model.currentProgress!
                                    .semester! // <--- добавили ! для semester
                                );
                      } else {
                        BlocProvider.of<BottomSheetWidgetCubit>(context)
                            .setPredmetsState(
                                toEvent: true,
                                progressModel: widget
                                    .model.currentProgress!, // <--- добавили !
                                closed: false,
                                semesters: widget
                                    .model.allTimeProgress!, // <--- добавили !
                                sem: widget.model.currentProgress!
                                    .semester! // <--- добавили ! для semester
                                );
                      }
                    },
                  ),
                  ProgressWidget(
                    title: "Прогресс за все время",
                    progress: widget.model.allTimeProgress!.progress!,
                    callback: () {
                      //Если экран пусто, то проиграть анимацию
                      if (widget.model.statusScreen == false) {
                        GetStorage().write("ANIMATIN", true);
                        BlocProvider.of<BottomSheetWidgetCubit>(context)
                            .setSemestState(
                                widget.model.allTimeProgress!, true);
                      } else {
                        BlocProvider.of<BottomSheetWidgetCubit>(context)
                            .setSemestState(
                                widget.model.allTimeProgress!, false);
                      }
                    },
                  ),
                ]
              ],
              options: CarouselOptions(
                  onPageChanged: (index, who) {
                    setState(() {
                      curIndex = index;
                    });
                  },
                  height: 100.h,
                  disableCenter: false,
                  enableInfiniteScroll: false,
                  viewportFraction: 0.93)),
          SizedBox(
            height: 14.w,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (widget.model.currentProgress == null) ...[
                DotWidget(
                  dotIndex: 0,
                  index: curIndex,
                ),
              ] else ...[
                DotWidget(
                  dotIndex: 0,
                  index: curIndex,
                ),
                SizedBox(
                  width: size3w,
                ),
                DotWidget(dotIndex: 1, index: curIndex),
              ]
            ],
          )
        ],
      ),
    );
  }
}
