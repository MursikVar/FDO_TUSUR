import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:tusur_fdo/global_utils/project_icons.dart';
import 'package:tusur_fdo/global_widgets/buttons/primary_button.dart';
import 'package:tusur_fdo/global_widgets/project_text.dart';
import 'package:get/get_navigation/src/routes/transitions_type.dart' as tr;
import 'package:tusur_fdo/screens/auth_screen/auth_screen.dart';

class RecoverySuccessScreen extends StatefulWidget {
  const RecoverySuccessScreen({Key? key}) : super(key: key);

  @override
  _RecoverySuccessScreenState createState() => _RecoverySuccessScreenState();
}

class _RecoverySuccessScreenState extends State<RecoverySuccessScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 27.w),
        child: Column(
          children: [
            SizedBox(
              height: 90.w,
            ),
            Image.asset(
              'assets/icons/fdo.png',
              width: 260.w,
              height: 71.w,
            ),
            SizedBox(
              height: 30.w,
            ),
            ProjectText(
              text: 'Восстановления пароля',
              fontWeight: FontWeight.w600,
              fontSize: 24,
              color: const Color.fromRGBO(24, 24, 24, 1),
            ),
            SizedBox(
              height: 93.w,
            ),
            SvgPicture.asset(ProjectIcons.success, width: 87.w, height: 87.w,),
            SizedBox(
              height: 30.w,
            ),
            ProjectText(
              text:
              'Запрос на восстановление пароля отправлен.\nОжидайте ссылку для востановления ',
              fontWeight: FontWeight.w500,
              fontSize: 12,
              textALign: TextAlign.center,
              color: const Color.fromRGBO(24, 24, 24, 1),
            ),
            SizedBox(
              height: 117.w,
            ),
            PrimaryButton(
              text: 'Перейти к авторизации',
              onPressed: (){
                Get.back();
                Get.back();
                // Get.offAll(
                //       () => const AuthScreen(),
                //   transition: tr.Transition.cupertino,
                // );
              },
            ),
          ],
        ),
      ),
    );
  }
}
