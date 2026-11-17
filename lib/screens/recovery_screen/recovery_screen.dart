// import 'package:appmetrica_plugin/appmetrica_plugin.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:tusur_fdo/global_utils/project_colors.dart';
import 'package:tusur_fdo/global_utils/project_text_field_style.dart';
import 'package:tusur_fdo/global_widgets/buttons/primary_button.dart';
import 'package:tusur_fdo/global_widgets/buttons/secondary_button.dart';
import 'package:tusur_fdo/global_widgets/error_screen.dart';
import 'package:tusur_fdo/global_widgets/project_text.dart';
import 'package:get/get_navigation/src/routes/transitions_type.dart' as tr;
import 'package:tusur_fdo/screens/recovery_screen/cubit/recovery_screen_cubit.dart';
import 'package:tusur_fdo/screens/recovery_screen/cubit/recovery_screen_state.dart';
import 'package:tusur_fdo/screens/recovery_screen/recovery_success_screen.dart';
import 'package:tusur_fdo/screens/recovery_screen/widgets/recovery_bottom_sheet.dart';

class RecoveryScreen extends StatefulWidget {
  const RecoveryScreen({Key? key}) : super(key: key);

  @override
  _RecoveryScreenState createState() => _RecoveryScreenState();
}

class _RecoveryScreenState extends State<RecoveryScreen> {
  FocusNode _focusLogin = FocusNode();
  FocusNode _focusLoginEmail = FocusNode();
  String errorText = '';
  bool error = false;
  bool eye = true;

  final _formKey = GlobalKey<FormState>();

  SizedBox s10 = SizedBox(
    height: 10.w,
  );

  TextEditingController _loginController = TextEditingController();
  TextEditingController _loginEmailController = TextEditingController();

  @override
  void initState() {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector (
      onTap: (){
        _focusLogin.unfocus();
        _focusLoginEmail.unfocus();
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        body: BlocConsumer<RecoveryScreenCubit, RecoveryScreenState>(
          listener: (context, state){
            if (state is RecoveryLoadingScreenState) {
              Get.dialog(Center(child: CupertinoActivityIndicator()),
                  barrierColor: Colors.white.withOpacity(0.3));
            }
            if (state is RecoverySuccessScreenState) {
              if (Get.isDialogOpen!) {
                Get.back();
              }
              Get.off(
                    () => const RecoverySuccessScreen(),
                transition: tr.Transition.cupertino,
              );
            }
            if (state is RecoveryPassErrorScreenState) {
              if (Get.isDialogOpen!) {
                Get.back();
              }
              setState(() {
                errorText = 'Указан неверный личный email';
              });
            }
          },
          builder: (context, state){
            if (Get.isDialogOpen!) {
              Get.back();
            }
            if(state is RecoveryErrorScreenState){
              return           ErrorScreen(
                onPressed: () {
                  BlocProvider.of<RecoveryScreenCubit>(context)
                      .emit(RecoveryInitScreenState());
                },
              );
            }
            return SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 27.w),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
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
                      text: 'Восстановление пароля',
                      fontWeight: FontWeight.w600,
                      fontSize: 24,
                      color: ProjectColors.mainText,
                    ),
                    SizedBox(
                      height: 25.w,
                    ),
                    ProjectText(
                      text:
                      'Укажите ваш логин и личный email. Мы отправим вам ссылку для восстановления пароля',
                      fontWeight: FontWeight.w500,
                      fontSize: 12,
                      textALign: TextAlign.center,
                      color: ProjectColors.mainText,
                    ),
                    SizedBox(
                      height: 56.w,
                    ),
                    Form(
                      key: _formKey,
                      child: Column(
                        children: [
                          SizedBox(
                            height: 56.w,
                            child: TextFormField(
                              controller: _loginController,
                              focusNode: _focusLogin,
                              validator: (val) => val!.isEmpty ? '' : null,
                              keyboardType: TextInputType.text,
                              decoration: ProjectTextFieldStyle.style(label: 'Логин'),
                            ),
                          ),
                          s10,
                          SizedBox(
                            height: 56.w,
                            child: TextFormField(
                              controller: _loginEmailController,
                              focusNode: _focusLoginEmail,
                              validator: (val) => val!.isEmpty ? '' : null,
                              keyboardType: TextInputType.text,
                              decoration:
                              ProjectTextFieldStyle.style(label: 'Личный email'),
                            ),
                          ),
                          if (errorText.isNotEmpty) ...[
                            SizedBox(
                              height: 20.w,
                            ),
                            ProjectText(
                              text: errorText,
                              color: ProjectColors.red,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ],
                          SizedBox(
                            height: 20.w,
                          ),
                          PrimaryButton(
                            text: 'Отправить',
                            onPressed: () {
                              // AppMetrica.reportEvent('Восстановление пароля');
                              if (!_formKey.currentState!.validate()) {
                                setState(() {
                                  errorText = 'Пожалуйста заполните все поля';
                                });
                              } else {
                                BlocProvider.of<RecoveryScreenCubit>(context).recovery(login: _loginController.text, email: _loginEmailController.text);
                              }
                            },
                          ),
                          s10,
                          SecondaryButton(
                            onPressed: () {
                              Get.back();
                            },
                            text: 'Войти',
                          ),
                          SizedBox(
                            height: 26.w,
                          ),
                          RichText(
                            textAlign: TextAlign.center,
                            text: TextSpan(
                              children: [
                                TextSpan(
                                  text: 'Другой личный',
                                  style: TextStyle(
                                    fontFamily: 'AvenirNext',
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12.w,
                                    color: ProjectColors.mainText,
                                  ),
                                ),
                                TextSpan(
                                  text: ' email ',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'AvenirNext',
                                    fontSize: 12.w,
                                    color: ProjectColors.blue,
                                  ),
                                  recognizer: TapGestureRecognizer()..onTap = (){
                                    // AppMetrica.reportEvent('Другой личный email');
                                    Get.bottomSheet(RecoveryBottomSheet());
                                  },
                                ),
                                TextSpan(
                                  text: 'или не\nприходит',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'AvenirNext',
                                    fontSize: 12.w,
                                    color: ProjectColors.mainText,
                                  ),
                                ),
                                TextSpan(
                                  text: ' письмо ',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    fontFamily: 'AvenirNext',
                                    fontSize: 12.w,
                                    color: ProjectColors.blue,
                                  ),
                                  recognizer: TapGestureRecognizer()..onTap = (){
                                    // AppMetrica.reportEvent('Не приходит письмо');
                                    Get.bottomSheet(RecoveryBottomSheet());
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
