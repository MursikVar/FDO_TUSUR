import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tusur_fdo/global_utils/project_colors.dart';
import 'package:tusur_fdo/global_widgets/project_text.dart';

class ProgressWidget extends StatefulWidget {
  late VoidCallback callback;
  late  String title;
  late int  progress;
  ProgressWidget({required this.title, required this.progress, required this.callback});
  @override
  _ProgressWidgetState createState() => _ProgressWidgetState();
}

class _ProgressWidgetState extends State<ProgressWidget> {
  double size92h = 92.h;
  double size335w = 335.w;
  double horPad = 10.w;
  double rad10 = 10.r;
  double fSize16 = 16.h;
  double size10h = 10.h;
  double fSize17 = 17.h;
  double size18h = 18.h;
  double size315w = 315.w;
  double size4w = 4.w;
  @override
  void initState() {
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: widget.callback,
      child: Padding(
        padding:  EdgeInsets.symmetric(horizontal: size4w),
        child: Container(
          height: size92h,
          width: size335w,
          padding: EdgeInsets.symmetric(horizontal: horPad),
          decoration: BoxDecoration(
            color: ProjectColors.progressBlue,
            borderRadius: BorderRadius.circular(rad10),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  ProjectText(
                    text: widget.title,
                    fontWeight: FontWeight.w400,
                    color: ProjectColors.white,
                    fontSize: fSize16,
                  ),
                  ProjectText(
                    text: "${widget.progress}%",
                    fontWeight: FontWeight.w500,
                    color: ProjectColors.white,
                    fontSize: fSize17,
                  ),
                ],
              ),
              SizedBox(
                height: size10h,
              ),
              Container(
                height: size18h,
                width: size335w,
                decoration: BoxDecoration(
                  color: ProjectColors.darkBlue,
                  borderRadius: BorderRadius.circular(rad10),
                ),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    height: size18h,
                    width: (size315w*0.01) * widget.progress,
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(rad10),
                        gradient: const LinearGradient(
                            begin: Alignment.centerLeft,
                            end: Alignment.centerRight,
                            colors: [
                          ProjectColors.progressOne,
                          ProjectColors.progressTwo,
                          ProjectColors.progressThree,
                        ])),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
