// import 'package:appmetrica_plugin/appmetrica_plugin.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:tusur_fdo/global_utils/project_colors.dart';
import 'package:tusur_fdo/global_utils/project_const.dart';
import 'package:tusur_fdo/global_utils/project_icons.dart';
import 'package:tusur_fdo/global_utils/project_text_field_style.dart';
import 'package:tusur_fdo/global_widgets/buttons/primary_button.dart';
import 'package:tusur_fdo/global_widgets/error_screen.dart';
import 'package:tusur_fdo/global_widgets/project_text.dart';
import 'package:tusur_fdo/main.dart';
import 'package:get/get_navigation/src/routes/transitions_type.dart' as tr;
import 'package:tusur_fdo/screens/auth_screen/cubit/auth_cubit_state.dart';
import 'package:tusur_fdo/screens/auth_screen/cubit/auth_screen_cubit.dart';
import 'package:tusur_fdo/screens/recovery_screen/recovery_screen.dart';
import 'package:tusur_fdo/screens/recovery_screen/recovery_screen_provider.dart';
// import 'package:url_launcher/url_launcher.dart';

import '../../global_widgets/buttons/secondary_button.dart';
import '../web_view_screen/web_view_screen.dart';

class AuthScreen extends StatefulWidget {
  // final String? regLink;
  const AuthScreen({Key? key}) : super(key: key);

  @override
  _AuthScreenState createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  FocusNode _focusLogin = FocusNode();
  FocusNode _focusPass = FocusNode();
  String errorText = '';
  bool error = false;
  bool eye = true;

  final _formKey = GlobalKey<FormState>();

  SizedBox s10 = SizedBox(
    height: 10.w,
  );

  TextEditingController _loginController = TextEditingController();
  TextEditingController _passController = TextEditingController();

  @override
  void initState() {
    SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        _focusLogin.unfocus();
        _focusPass.unfocus();
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        body: BlocConsumer<AuthScreenCubit, AuthScreenState>(
          listener: (context, state) {
            if (state is AuthLoadingScreenState) {
              Get.dialog(Center(child: CupertinoActivityIndicator()),
                  barrierColor: Colors.white.withOpacity(0.3));
            }
            if (state is AuthSuccessLoginScreenState) {
              if (Get.isDialogOpen!) {
                Get.back();
              }
              Get.offAll(
                () =>  MainScreenProvider(),
                transition: tr.Transition.cupertino,
              );
            }
            if (state is AuthErrorLoginScreenState) {
              if (Get.isDialogOpen!) {
                Get.back();
              }
              setState(() {
                errorText = 'Неверно введен логин / пароль';
              });
            }
            // if (state is AuthErrorScreenState) { //Альтернатива в виде другого экрана
            //   if(Get.isDialogOpen!){
            //     Get.back();
            //   }
            //   Get.to(() => ErrorScreen(
            //         onPressed: () {
            //           Get.back();
            //         },
            //       ));
            // }
          },
          builder: (context, state) {
            if (Get.isDialogOpen!) {
              Get.back();
            }
            if (state is AuthErrorScreenState) {
              return ErrorScreen(
                onPressed: () {
                  BlocProvider.of<AuthScreenCubit>(context)
                      .emit(AuthInitScreenState());
                },
              );
            }
            return SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    height: 120.w,
                  ),
                  GestureDetector(
                    onTap: (){
                      // AppMetrica.reportEvent('Переход на сайт');
                      // launch('https://fdo.tusur.ru');
                    },
                    behavior: HitTestBehavior.translucent,
                    child: Image.asset(
                      'assets/icons/fdo.png',
                      width: 260.w,
                      height: 71.w,
                    ),
                  ),
                  SizedBox(
                    height: 116.w,
                  ),
                  Form(
                    key: _formKey,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 27.w),
                      child: Column(
                        children: [
                          ProjectText(
                            text: 'Вход',
                            fontWeight: FontWeight.w600,
                            fontSize: 24,
                          ),
                          SizedBox(
                            height: 26.w,
                          ),
                          SizedBox(
                            height: 56.w,
                            child: TextFormField(
                              key: Key("login"),
                              controller: _loginController,
                              focusNode: _focusLogin,
                              validator: validate,
                              keyboardType: TextInputType.text,
                              decoration:
                                  ProjectTextFieldStyle.style(label: 'Логин'),
                            ),
                          ),
                          s10,
                          SizedBox(
                            height: 56.w,
                            child: TextFormField(
                              key: Key("password"),
                              obscureText: eye,
                              controller: _passController,
                              focusNode: _focusPass,
                              validator: validate,
                              keyboardType: TextInputType.text,
                              decoration: InputDecoration(
                                suffixIcon: GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      eye = !eye;
                                    });
                                  },
                                  child: Padding(
                                    padding: EdgeInsets.all(12.w),
                                    child: eye
                                        ? SvgPicture.asset(
                                            ProjectIcons.eye,
                                            width: 24.w,
                                            height: 24.h,
                                          )
                                        : SvgPicture.asset(
                                            ProjectIcons.eyeClose,
                                            width: 24.w,
                                            height: 24.h,
                                          ),
                                  ),
                                ),
                                fillColor: const Color.fromRGBO(245, 245, 245, 1),
                                filled: true,
                                contentPadding: EdgeInsets.only(
                                  top: 16.w,
                                  left: 23.w,
                                  bottom: 16.w,
                                ),
                                labelText: 'Пароль',
                                alignLabelWithHint: true,
                                labelStyle: TextStyle(
                                  fontSize: 18.w,
                                  fontWeight: FontWeight.w500,
                                  color: ProjectColors.tabsText,
                                ),
                                errorStyle: const TextStyle(
                                  color: Colors.transparent,
                                  fontSize: 0,
                                  height: 0,
                                ),
                                focusedErrorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(5.w),
                                  borderSide: BorderSide(
                                      color: ProjectColors.red, width: 1.w),
                                ),
                                errorText: null,
                                errorBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(5.w),
                                  borderSide: BorderSide(
                                      color: ProjectColors.red, width: 1.w),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(5.w),
                                  borderSide: BorderSide(
                                      color:
                                          const Color.fromRGBO(245, 245, 245, 1),
                                      width: 1.w),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(5.w),
                                  borderSide: BorderSide(
                                      color:
                                          const Color.fromRGBO(245, 245, 245, 1),
                                      width: 1.w),
                                ),
                              ),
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
                            keyStr: "submit",
                            text: 'Войти',
                            onPressed: () {
                              if (!_formKey.currentState!.validate()) {
                                setState(() {
                                  errorText = 'Пожалуйста заполните все поля';
                                });
                              } else {
                                // AppMetrica.reportEvent('Авторизация');
                                BlocProvider.of<AuthScreenCubit>(context).login(
                                    login: _loginController.text,
                                    password: _passController.text);
                              }
                            },
                          ),
                          SizedBox(
                            height: 10.w,
                          ),
                          Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              ProjectText(
                                text: 'Забыли пароль? ',
                                fontSize: 12,
                                fontWeight: FontWeight.w500,
                                color: ProjectColors.mainText,
                              ),
                              TextButton(
                                onPressed: () {

                                  Get.to(
                                    () => const RecoveryScreenProvider(),
                                    transition: tr.Transition.cupertino,
                                    popGesture: true,
                                  );
                                },
                                style: TextButton.styleFrom(
                                  padding: EdgeInsets.zero,
                                  splashFactory: NoSplash.splashFactory,
                                ),
                                child: ProjectText(
                                  text: 'Восстановить',
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: ProjectColors.blue,
                                ),
                              ),
                            ],
                          ),
                          SizedBox(
                            height: 20.w,
                          ),
                          TextButton(onPressed: (){
                            Get.to(
                                  () => WebViewScreen(
                                title: "Регистрация",
                                url: GetStorage().read(ProjectConsts.REG_LINK),
                                isQR: false,),
                              transition: tr.Transition.cupertino,
                              popGesture: true,
                            );
                          },  child: ProjectText(
                            text: 'Регистрация',
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: ProjectColors.blue,
                          ),),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  String? validate(String? val) {
    setState(() {
      errorText = '';
    });
    if (val!.isEmpty) {
      return '';
    } else {
      return null;
    }
  }
}
