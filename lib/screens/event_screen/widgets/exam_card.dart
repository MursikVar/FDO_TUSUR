import 'package:flutter/material.dart';
import 'package:tusur_fdo/global_utils/project_colors.dart';
import 'package:tusur_fdo/global_widgets/base_container.dart';
import 'package:tusur_fdo/global_widgets/project_text.dart';
import 'package:tusur_fdo/models/event_model.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ExamCard extends StatelessWidget {
  Sessions model;

  ExamCard({required this.model});

  @override
  Widget build(BuildContext context) {
    String temp;
    if(model.season == "1"){
      temp = 'осенн';
    }else{
      if(model.season == "0"){
        temp = 'весенн';
      }
      else{
        return Container();
      }
    }
    String semestr = "Семестр: ${temp}ий с ${model.dateSemBegin} по ${model.dateSemEnd}";
    String sess = "Сессия: ${temp}яя с ${model.dateStart} по ${model.dateEnd}";
    return Container(
      padding: EdgeInsets.only(left: 15.w, right: 15.w, top: 10.w),
      child: BaseContainer(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical:14.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ProjectText(text: semestr, fontSize: 14, fontWeight: FontWeight.w600, color: ProjectColors.headerText,),
              SizedBox(height: 10.w,),
              ProjectText(text: sess, fontSize: 14, fontWeight: FontWeight.w600, color: ProjectColors.headerText,),
            ],
          ),
        ),
      ),
    );
  }
}
