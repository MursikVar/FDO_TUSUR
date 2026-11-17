import 'package:flutter/material.dart';
import 'package:tusur_fdo/global_utils/project_colors.dart';
import 'package:tusur_fdo/global_widgets/base_container.dart';
import 'package:tusur_fdo/global_widgets/project_text.dart';
import 'package:tusur_fdo/models/event_model.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NotificationCard extends StatelessWidget {
  Notifications model;

  NotificationCard({required this.model});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(left: 15.w, right: 15.w, top: 10.w),
      child: BaseContainer(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical:14.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ProjectText(text: model.title!, fontSize: 14, fontWeight: FontWeight.w700, color: ProjectColors.headerText,),
              SizedBox(height: 8.w,),
              ProjectText(text: model.body!, color: ProjectColors.mainText),
              SizedBox(height: 7.w,),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                mainAxisSize: MainAxisSize.max,
                children: [
                  ProjectText(text: model.dateTime!, fontSize: 11, color: ProjectColors.helpText,),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
