import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tusur_fdo/global_utils/project_colors.dart';
import 'package:tusur_fdo/global_widgets/project_text.dart';

class RecoveryBottomSheet extends StatefulWidget {
  const RecoveryBottomSheet({Key? key}) : super(key: key);

  @override
  _RecoveryBottomSheetState createState() => _RecoveryBottomSheetState();
}

class _RecoveryBottomSheetState extends State<RecoveryBottomSheet> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 323.w,
      decoration: BoxDecoration(
          boxShadow: const [
            BoxShadow(
              color: Colors.black38,
              blurRadius: 8,
              spreadRadius: 1,
            ),
          ],
          color: ProjectColors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(30.w),
            topRight: Radius.circular(30.w),
          )),
      child: Column(
        // mainAxisSize: MainAxisSize.min,
        // mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(
            height: 10.w,
          ),
          Container(
            width: 70.w,
            height: 6.w,
            decoration: BoxDecoration(
              color: const Color.fromRGBO(210, 210, 210, 1),
              borderRadius: BorderRadius.circular(10.w),
            ),
          ),
          SizedBox(
            height: 21.w,
          ),
          SizedBox(
            width: 289.w,
            child: ProjectText(
              text: 'Если у вас другой личный e-mail или не приходит письмо',
              fontSize: 18,
              color: ProjectColors.blue,
              fontWeight: FontWeight.w600,
              textALign: TextAlign.center,
            ),
          ),
          SizedBox(
            height: 14.w,
          ),
          SizedBox(
            width: 343.w,
            child: ProjectText(
              text: 'Вам необходимо:',
              fontSize: 14,
              color: ProjectColors.mainText,
              fontWeight: FontWeight.w600,
              textALign: TextAlign.start,
            ),
          ),
          SizedBox(
            height: 8.w,
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(top: 3.w),
                child: Icon(
                  Icons.circle,
                  color: ProjectColors.blue,
                  size: 11.w,
                ),
              ),
              SizedBox(
                width: 11.w,
              ),
              SizedBox(
                width: 300.w,
                child: RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text:
                            'Сообщить адрес Вашей электронной почты в Диспетчерский отдел ФДО по телефону ',
                        style: TextStyle(
                          fontSize: 12.w,
                          color: ProjectColors.mainText,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      TextSpan(
                        text: '\n8 (800) 775-0951',
                        style: TextStyle(
                          fontSize: 12.w,
                          color: ProjectColors.blue,
                          fontWeight: FontWeight.w500,
                        ),
                        recognizer: TapGestureRecognizer()..onTap = () {},
                      ),
                      TextSpan(
                        text: ' (звонок бесплатный по России)',
                        style: TextStyle(
                          fontSize: 12.w,
                          color: ProjectColors.mainText,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 16.w,
          ),
          Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.only(top: 3.w),
                child: const Icon(
                  Icons.circle,
                  color: ProjectColors.blue,
                  size: 11,
                ),
              ),
              SizedBox(
                width: 11.w,
              ),
              SizedBox(
                width: 300.w,
                child: RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text:
                            'И отправить письмо с этого ящика на электронную почту ',
                        style: TextStyle(
                          fontSize: 12.w,
                          color: ProjectColors.mainText,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      TextSpan(
                        text: 'problems@fdo.tusur.ru',
                        style: TextStyle(
                          fontSize: 12.w,
                          color: ProjectColors.blue,
                          fontWeight: FontWeight.w500,
                        ),
                        recognizer: TapGestureRecognizer()..onTap = () {},
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          SizedBox(
            height: 20.w,
          ),
          SizedBox(
            width: 335.w,
            child: ProjectText(
                text:
                    'После регистрации, Вашего личного email, вы сможете снова войти в кабинет и поменять пароль.',
                fontSize: 12,
                color: ProjectColors.mainText,
                fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}
