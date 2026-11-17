import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tusur_fdo/global_utils/nav_bar_cubit/nav_bar_cubit.dart';
import 'package:tusur_fdo/global_utils/project_colors.dart';
import 'package:tusur_fdo/global_widgets/project_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HistoryWidget extends StatefulWidget {
  late String name;
  late int index;
  HistoryWidget({required this.name, required this.index});


  @override
  _HistoryWidgetState createState() => _HistoryWidgetState();
}

class _HistoryWidgetState extends State<HistoryWidget> {
  double width = 280.w;
  double pad = 10.w;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: (){
        log(widget.index.toString(), name:"Индекс при нажатии");
        BlocProvider.of<NavBarCubit>(context).setCurrenState(2, widget.index);

      },
      child: Container(
          padding: EdgeInsets.symmetric(vertical: pad),
          width: width,
           child : Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Flexible(
                  child: ProjectText(
                    text: widget.name,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: ProjectColors.descBlack,
                  ),
                ),
              ],
          )
      ),
    );
  }
}
