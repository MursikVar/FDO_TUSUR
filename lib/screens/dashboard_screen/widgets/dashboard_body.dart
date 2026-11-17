import 'dart:io';

import 'package:get/get.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_storage/get_storage.dart';
import 'package:tusur_fdo/global_utils/project_colors.dart';
import 'package:tusur_fdo/global_utils/project_const.dart';
import 'package:tusur_fdo/models/dashboard_model.dart';
import 'package:tusur_fdo/screens/dashboard_screen/widgets/name_widget.dart';
import 'package:tusur_fdo/screens/dashboard_screen/widgets/progress_carousel.dart';

class DashboardBody extends StatefulWidget {
  late DashboardModel model;

  DashboardBody({required this.model});

  @override
  _DashboardBodyState createState() => _DashboardBodyState();
}

class _DashboardBodyState extends State<DashboardBody>
    with SingleTickerProviderStateMixin {
  double profileHeight = 360.h;
  double size40h = 40.h;
  double size18h = 18.h;
  double size20w = 20.w;
  double size22w = 22.5.w;
  double size20h = 20.h;
  double leftPad = 20.w;
  double size26h = 26.h;
  double off = Get.height <= 640 ? -1.7.w : -1.35.w;
  bool anim = true;
  late Tween<Offset> corouserTween;
  late AnimationController _controllerCorousel;

  @override
  void initState() {
    corouserTween = Tween<Offset>(
      begin: Offset.zero,
      end: Offset(0.0, off),
    );
    _controllerCorousel =
        AnimationController(vsync: this, duration: Duration(milliseconds: 500));
    reverseAnimation();
    GetStorage().listenKey(ProjectConsts.ANIMATING, (value) {
      if (value) {
        if (anim) {
          corouserTween = Tween<Offset>(
            begin: Offset.zero,
            end: Offset(0.0, off),
          );
          _controllerCorousel.reset();
          _controllerCorousel.forward();
          anim = false;
        }
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
        height: Get.height,
        width: Get.width,
        child: Align(
          alignment: Alignment.topCenter,
          child: Container(
            width: Get.width,
            decoration: const BoxDecoration(
                gradient: LinearGradient(
              begin: Alignment.bottomLeft,
              end: Alignment.topRight,
              colors: [
                ProjectColors.linearOne,
                ProjectColors.linearTwo,
                ProjectColors.linearThree,
              ],
            )),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (Platform.isIOS)
                  SizedBox(
                    height: 5.w,
                  ),
                NameWidget(
                  name: widget.model.name!,
                  path: widget.model.profile!.photo,
                  status: widget.model.statusScreen!,
                ),
                widget.model.statusScreen == false
                    ? SlideTransition(
                        position: _controllerCorousel.drive(corouserTween),
                        child: ProgressCarousel(
                          model: widget.model,
                        ),
                      )
                    : ProgressCarousel(
                        model: widget.model,
                      ),
              ],
            ),
          ),
        ));
  }

  void reverseAnimation() {
    GetStorage().listenKey(ProjectConsts.REVERSE_ANIMATION, (value) {
      if (value && mounted) {
        setState(() {
          corouserTween = Tween<Offset>(
            begin: Offset(0.0, off),
            end: Offset.zero,
          );
          _controllerCorousel.reset();
          _controllerCorousel.forward();
          anim = true;
        });
      }
    });
  }
}
