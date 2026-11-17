import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tusur_fdo/global_utils/project_icons.dart';
import 'package:tusur_fdo/global_widgets/buttons/primary_button.dart';
import 'package:tusur_fdo/global_widgets/project_text.dart';

class ProjectErrorWidget extends StatelessWidget {
  final Function() callback;
  final String text;

  ProjectErrorWidget({
    required this.callback,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              ProjectIcons.noInternet,
              width: 100.w,
              height: 100.w,
            ),
            SizedBox(
              height: 20.w,
            ),
            Container(
              width: 280.w,
              child: ProjectText(
                text: text,
                fontWeight: FontWeight.w500,
                fontSize: 14,
                textALign: TextAlign.center,
              ),
            ),
            SizedBox(
              height: 35.w,
            ),
            PrimaryButton(
                onPressed: this.callback,
                text: "Попробовать снова",
                isSmall: true)
          ],
        ),
      ),
    );
  }
}
