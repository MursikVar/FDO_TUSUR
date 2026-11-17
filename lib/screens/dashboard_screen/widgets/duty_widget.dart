import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tusur_fdo/global_utils/nav_bar_cubit/nav_bar_cubit.dart';
import 'package:tusur_fdo/global_utils/project_colors.dart';
import 'package:tusur_fdo/global_widgets/project_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
class DutyWidget extends StatelessWidget {
  final String name;
  final int semester;
  final int index;

  DutyWidget({required this.name, required this.semester, required this.index});

  @override
  Widget build(BuildContext context) {
    double width = 270.w;
    double  pad = 10.w;
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: (){
        BlocProvider.of<NavBarCubit>(context).setCurrenState(2, index);
      },
      child: Container(
        width: width,
        padding: EdgeInsets.symmetric(vertical: 10),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Flexible(
              child: ProjectText(
                  text: name,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: ProjectColors.descBlack,
                ),
            ),
             ProjectText(
              fontSize: 12,
              fontWeight: FontWeight.w500,
              text: "${semester}",
              color: ProjectColors.helpText,
            )
          ],
        ),
      ),
    );
  }
}
