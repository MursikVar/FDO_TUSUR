import 'dart:async';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:tusur_fdo/global_utils/project_colors.dart';
import 'package:tusur_fdo/global_utils/project_const.dart';
import 'package:tusur_fdo/global_utils/project_icons.dart';
import 'package:tusur_fdo/global_widgets/project_text.dart';

class NameWidget extends StatefulWidget {
  String name = "";
  String? path;
  late bool status;

  NameWidget({required this.name, this.path, required this.status});

  @override
  _NameWidgetState createState() => _NameWidgetState();
}

class _NameWidgetState extends State<NameWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  Offset textX =
      Get.height <= 640 ? Offset(0.55.w, -3.2.w) : Offset(0.48.w, -3.w);
  late Tween<Offset> controllerTween;
  late Tween<Offset> controllerAvatar;
  double size80h = 80.h;
  double size80w = 80.w;
  double size15w = 15.w;
  double fontSize = 20;
  double avatarRadius = 40.w;
  double topPad = 126.w;
  bool isRebuild = true;
  double verTextPad = 32.w;
  double verBottomPad = 50.w;
  double topPadForNoAnimated = 65.w;
  double bottomPad = 26.w;
  bool anim = true;
  String baseUrl = 'https://mobile.study.tusur.ru/';

  @override
  void initState() {
    controllerTween = Tween<Offset>(
      begin: Offset.zero,
      end: textX,
    );
    controllerAvatar =
        Tween<Offset>(begin: Offset.zero, end: Offset(0.0, -0.7.w));
    _controller =
        AnimationController(vsync: this, duration: Duration(milliseconds: 500));
    CurvedAnimation curvedAnimation =
        CurvedAnimation(parent: _controller, curve: Curves.bounceOut);
    controllerTween.animate(curvedAnimation);
    controllerAvatar.animate(curvedAnimation);
    reverseAnimated();
    GetStorage().listenKey(ProjectConsts.ANIMATING, (value) {
      if (value) {
        if (anim) {
          controllerTween = Tween<Offset>(
            begin: Offset.zero,
            end: textX,
          );
          controllerAvatar =
              Tween<Offset>(begin: Offset.zero, end: Offset(0.0, -0.7.w));
          _controller.reset();
          _controller.forward();
          anim = false;
        }
      }
    });
    log(widget.path!.isEmpty.toString(), name: "Пуста ли картинка");
    log(widget.path!, name: "Путь до фото");

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return widget.status == false
        ? Stack(
            children: [
              Container(
                padding: EdgeInsets.only(left: size15w),
                width: Get.width,
                color: Colors.transparent,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: topPad,
                    ),
                    (widget.path == null || widget.path == '')
                        ? SlideTransition(
                            position: _controller.drive(controllerAvatar),
                            child: CircleAvatar(
                              radius: avatarRadius,
                              backgroundImage: AssetImage(
                                ProjectIcons.avatar,
                              ),
                            ))
                        : SlideTransition(
                            position: _controller.drive(controllerAvatar),
                            child: CircleAvatar(
                              radius: avatarRadius,
                              foregroundImage: NetworkImage(
                                "http://devel.fdo.tusur.ru/mobile-api/yii2-app-basic/web/" +
                                    widget.path!,
                              ),
                              backgroundImage: AssetImage(
                                ProjectIcons.avatar,
                              ),
                            )),
                    SizedBox(
                      height: verTextPad,
                    ),
                    SlideTransition(
                      position: _controller.drive(controllerTween),
                      child: Container(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ProjectText(
                                text: "${widget.name},",
                                fontSize: fontSize,
                                fontWeight: FontWeight.w700,
                                color: ProjectColors.white),
                            ProjectText(
                                text: ProjectConsts.HELLO,
                                fontSize: fontSize,
                                fontWeight: FontWeight.w400,
                                color: ProjectColors.white),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(height: verBottomPad),
                  ],
                ),
              ),
            ],
          )
        : Container(
            width: Get.width,
            color: Colors.transparent,
            child: Column(
              children: [
                SizedBox(
                  height: topPadForNoAnimated,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: size15w,
                    ),
                    widget.path == null || widget.path == ''
                        ? Container(
                            width: 70.w,
                            height: 70.w,
                            child: CircleAvatar(
                              child: Image.asset(
                                ProjectIcons.avatar,
                              ),
                            ),
                          )
                        : Container(
                            width: 70.w,
                            height: 70.w,
                            child: CircleAvatar(
                              foregroundImage:
                                  NetworkImage(baseUrl + widget.path!),
                              backgroundImage: AssetImage(ProjectIcons.avatar),
                            ),
                          ),
                    SizedBox(
                      width: size15w,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        ProjectText(
                            text: "${widget.name},",
                            fontSize: fontSize,
                            fontWeight: FontWeight.w700,
                            color: ProjectColors.white),
                        ProjectText(
                            text: ProjectConsts.HELLO,
                            fontSize: fontSize,
                            fontWeight: FontWeight.w400,
                            color: ProjectColors.white),
                      ],
                    )
                  ],
                ),
                Container(
                    height: bottomPad,
                    color: Colors.red,
                    child: SizedBox(height: verBottomPad)),
              ],
            ),
          );
  }

  void reverseAnimated() {
    GetStorage().listenKey(ProjectConsts.REVERSE_ANIMATION, (value) {
      if (value && mounted) {
        setState(() {
          controllerTween = Tween<Offset>(
            begin: textX,
            end: Offset.zero,
          );
          controllerAvatar =
              Tween<Offset>(begin: Offset(0.0, -0.7.w), end: Offset.zero);
        });
        _controller.reset();
        _controller.forward();
        setState(() {
          anim = true;
        });
      }
    });
  }
}
