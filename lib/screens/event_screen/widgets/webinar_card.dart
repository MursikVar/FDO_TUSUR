import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:tusur_fdo/global_utils/project_colors.dart';
import 'package:tusur_fdo/global_widgets/base_container.dart';
import 'package:tusur_fdo/global_widgets/project_text.dart';
import 'package:tusur_fdo/models/event_model.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:url_launcher/url_launcher.dart';

class WebinarCard extends StatelessWidget {
  Webinars model;

  WebinarCard({required this.model});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        if(model.link != ''){
          // launch(model.link!);
        }
      },
      child: Container(
        padding: EdgeInsets.only(left: 15.w, right: 15.w, top: 10.w),
        child: BaseContainer(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical:14.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    ProjectText(text: model.startDateTime! + " (МСК)", fontSize: 11, color: ProjectColors.helpText,),
                    Container(),]),
                SizedBox(height: 10.w,),
                ProjectText(text: model.discipline!, fontSize: 14, fontWeight: FontWeight.w700, color: ProjectColors.headerText,),
                    SizedBox(height: 5.w,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    ProjectText(text: model.teacher!, color: ProjectColors.mainText),
                    Container()
                  ],
                ),



              ],
            ),
          ),
        ),
      ),
    );
  }
}
