import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tusur_fdo/global_utils/project_colors.dart';
import 'package:tusur_fdo/global_utils/project_icons.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tusur_fdo/global_widgets/buttons/primary_button.dart';
import 'package:tusur_fdo/global_widgets/project_text.dart';

class ErrorScreen extends StatelessWidget {
  final Function()? onPressed;
  final String? text;
  final bool isCrashApp;

  const ErrorScreen({this.onPressed, this.text, this.isCrashApp = false});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(ProjectIcons.noInternet, width: 100.w, height: 100.w,),
            SizedBox(
              height: 20.w,
            ),
            ProjectText(
              text: text ?? 'Произошла ошибка, попробуйте\nповторить позже',
              color: ProjectColors.mainText,
              fontSize: 14,
              fontWeight: FontWeight.w500,
              textALign: TextAlign.center,
            ),
            SizedBox(
              height: 35.w,
            ),
            PrimaryButton(onPressed: onPressed, text: isCrashApp ? 'Закрыть приложение' : 'Попробовать снова'),
          ],
        ),
      ),
    );
  }
}
