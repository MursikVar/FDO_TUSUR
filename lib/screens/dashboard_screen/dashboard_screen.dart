import 'dart:async';
import 'dart:developer';
// import 'package:appmetrica_plugin/appmetrica_plugin.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'package:tusur_fdo/global_utils/project_colors.dart';
import 'package:tusur_fdo/global_utils/project_const.dart';
import 'package:tusur_fdo/global_utils/project_icons.dart';
import 'package:tusur_fdo/global_widgets/bottom_sheet/animated_controller.dart';
import 'package:tusur_fdo/global_widgets/bottom_sheet/project_bottom_sheet.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tusur_fdo/global_widgets/error_screen.dart';
import 'package:tusur_fdo/main.dart';
import 'package:tusur_fdo/models/curator_model.dart';
import 'package:tusur_fdo/models/profile_model.dart';
import 'package:tusur_fdo/screens/dashboard_screen/cubit/dashboard_screen_cubit.dart';
import 'package:tusur_fdo/screens/dashboard_screen/cubit/dashboard_screen_state.dart';
import 'package:tusur_fdo/screens/dashboard_screen/widgets/bottom_sheet.dart';
import 'package:tusur_fdo/screens/dashboard_screen/widgets/dashboard_body.dart';
import 'package:tusur_fdo/screens/profile_screen/profile_screen_provider.dart';
import 'package:tusur_fdo/screens/settings_screen/settings_screen.dart';
import 'package:get/get_navigation/src/routes/transitions_type.dart' as tr;

class DashboardScreen extends StatefulWidget {
  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen>
    with TickerProviderStateMixin {
  double size18h = 18.h;
  double size20w = 20.w;
  double size22w = 22.5.w;
  late double perLower;
  late double perUpper;
  late RubberAnimationController _controller;
  bool isOpenBottom = false;
  bool isChanged = false;
  bool enableSwitch = true;
  double perLowerHeight = Get.height <= 700 ? 400.h : 456.h;
  double perUpperHeight = Get.height <= 700 ? 580.h : 640.h;
  Color iconColor = Colors.white;
  ProfileModel profileModel = ProfileModel();

  String dataMD = """
            ![картинка](https://cdn-icons-png.flaticon.com/128/16674/16674439.png)
            #### Уважаемый Евгений Борисович 
            До **3 мая 2024 г.** Вам нужно было внести очередную оплату за обучение.\
            Информация об оплате не поступила, просим внести оплату за обучение в разделе «Платежи» личного кабинета.\
            Если возникли вопросы, обратитесь к Вашему куратору по финансовым вопросам: <ФИО куратора>, <dvl@fdo.tusur.ru>, <телефон бесплатной линии> и <телефоны имеющихся мессенджеров (при наличии)>.\
            \
            С уважением, ФДО ТУСУР

            """;

  @override
  void initState() {
    // WidgetsBinding.instance?.addPostFrameCallback((_) {
    //   // Show the alert dialog
    //   Get.dialog(
    //     AlertDialog(
    //       content: MarkdownBody(
    //         data: dataMD,
    //       ),
    //     ),
    //   );
    // });
    perLower = ((perLowerHeight * 100) / Get.height) / 100;
    perUpper = ((perUpperHeight * 100) / Get.height) / 100;
    _controller = RubberAnimationController(
      vsync: this,
      lowerBoundValue: AnimationControllerValue(percentage: 0),
      upperBoundValue: AnimationControllerValue(percentage: perUpper),
      initialValue: 0,
      duration: Duration(milliseconds: 500),
    );

    addStorageListner();
    addReverseListner();

    //

    _controller.enabled = true;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        extendBodyBehindAppBar: true,
        appBar: AppBar(
          actions: [
            BlocBuilder<DashboardScreenCubit, DashboarScreenState>(
              builder: (context, state) {
                if (state is DashboardScreenLoadingState) {
                  return Container();
                }
                if (state is DashboardScreenLoadedState) {
                  return Row(
                    children: [
                      GestureDetector(
                        behavior: HitTestBehavior.translucent,
                        onTap: profile,
                        child: Padding(
                          padding: EdgeInsets.all(5.w),
                          child: SvgPicture.asset(
                            ProjectIcons.student,
                            height: size18h * 1.5 - 3.h,
                            width: size20w * 1.5,
                            color: ProjectColors.white,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: size22w - 5.w,
                      ),
                      GestureDetector(
                        behavior: HitTestBehavior.translucent,
                        onTap: setting,
                        child: Padding(
                          padding: EdgeInsets.all(5.w),
                          child: SvgPicture.asset(
                            ProjectIcons.setting,
                            height: size18h * 1.5 + 6.h,
                            width: size20w * 1.5,
                            color: ProjectColors.white,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: size22w - 7.w,
                      ),
                    ],
                  );
                }
                return Container();
              },
            )
          ],
          systemOverlayStyle: SystemUiOverlayStyle.light,
          elevation: 0,
          backgroundColor: Colors.transparent,
        ),
        backgroundColor: ProjectColors.blue,
        body: BlocConsumer<DashboardScreenCubit, DashboarScreenState>(
            builder: (context, state) {
          if (state is DashboardScreenLoadingState) {
            SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark);
            BlocProvider.of<DashboardScreenCubit>(context).loading();
            return Container(
              color: ProjectColors.background,
              child: Center(
                child: CupertinoActivityIndicator(),
              ),
            );
          } else if (state is DashboardScreenLoadedState) {
            SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.light);
            profileModel = state.model.profile!;

            if (state.model.statusScreen == true) {
              _controller = RubberAnimationController(
                vsync: this,
                lowerBoundValue: AnimationControllerValue(percentage: perLower),
                upperBoundValue: AnimationControllerValue(percentage: perUpper),
                initialValue: perLower,
                duration: Duration(milliseconds: 200),
              );
            }
            return Stack(
              children: [
                Align(
                  alignment: Alignment.bottomCenter,
                  child: RubberBottomSheet(
                    scrollController: globalScroll,
                    animationController: _controller,
                    lowerLayer: DashboardBody(model: state.model),
                    upperLayer: BottomSheetWidget(model: state.model),
                  ),
                )
              ],
            );
          } else if (state is DashboardScreenErrorState) {
            return ErrorScreen(
              onPressed: () {
                BlocProvider.of<DashboardScreenCubit>(context)
                    .emit(DashboardScreenLoadingState());
              },
            );
          }
          return Container(
            color: ProjectColors.background,
            child: Center(
              child: CupertinoActivityIndicator(),
            ),
          );
        }, listener: (context, state) {
          if (state is DashboardScreenLoadingState) {
            setState(() {
              iconColor = Colors.transparent;
            });
          } else {
            setState(() {
              iconColor = ProjectColors.white;
            });
          }
        }));
  }

  void profile() {
    // AppMetrica.reportEvent('Профиль');
    log("TAP");
    Get.to(
        ProfileScreenProvider(
          person: profileModel,
        ),
        transition: tr.Transition.cupertino,
        popGesture: true)!.then((value) => BlocProvider.of<DashboardScreenCubit>(context).emit(DashboardScreenLoadingState()));
  }

  void setting() {
    // AppMetrica.reportEvent('Настройки');
    Get.to(SettingsScreen(),
        transition: tr.Transition.cupertino, popGesture: true);
  }

  void addStorageListner() {
    GetStorage().listenKey(ProjectConsts.ANIMATING, (value) {
      log(value.toString(), name: "value");
      if (value && mounted && !isOpenBottom) {
        setState(() {
          _controller = RubberAnimationController(
            vsync: this,
            lowerBoundValue: AnimationControllerValue(percentage: 0),
            upperBoundValue: AnimationControllerValue(percentage: perUpper),
            initialValue: 0,
            duration: Duration(milliseconds: 500),
          );
          isOpenBottom = true;
        });
        _controller.animateTo(to: perLower, curve: Curves.easeInCirc);
        _controller.addListener(() {
          if (_controller.isCompleted) {
            setState(() {
              log("completed");
              GetStorage().write(ProjectConsts.ANIMATING, false);
              _controller = RubberAnimationController(
                vsync: this,
                lowerBoundValue: AnimationControllerValue(percentage: perLower),
                upperBoundValue: AnimationControllerValue(percentage: perUpper),
                initialValue: perLower,
                duration: const Duration(milliseconds: 200),
              );
            });
          }
        });
      }
    });
  }

  void addReverseListner() {
    GetStorage().listenKey(ProjectConsts.REVERSE_ANIMATION, (value) {
      if (value && mounted) {
        setState(() {
          _controller = RubberAnimationController(
            vsync: this,
            lowerBoundValue: AnimationControllerValue(percentage: 0),
            upperBoundValue: AnimationControllerValue(percentage: perUpper),
            initialValue: perLower,
            duration: Duration(milliseconds: 500),
          );
          _controller.animateTo(to: 0.0000001);

          isOpenBottom = false;
        });
      }
    });
  }
}
