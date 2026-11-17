import 'dart:io';

import 'package:easy_mask/easy_mask.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:path/path.dart';
import 'package:tusur_fdo/global_utils/project_colors.dart';
import 'package:tusur_fdo/global_utils/project_icons.dart';
import 'package:tusur_fdo/global_widgets/buttons/primary_button.dart';
import 'package:tusur_fdo/global_widgets/buttons/secondary_button.dart';
import 'package:tusur_fdo/global_widgets/project_appbar.dart';
import 'package:tusur_fdo/global_widgets/project_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tusur_fdo/screens/consultant_screen/cubit/consultant_screen_cubit.dart';
import 'package:tusur_fdo/screens/consultant_screen/cubit/consultant_screen_state.dart';
import 'package:permission_handler/permission_handler.dart';

class ConsultantScreen extends StatefulWidget {
  const ConsultantScreen({Key? key}) : super(key: key);

  @override
  _ConsultantScreenState createState() => _ConsultantScreenState();
}

class _ConsultantScreenState extends State<ConsultantScreen> {
  FocusNode _focusPhone = FocusNode();
  FocusNode _focusQuestion = FocusNode();
  bool isError = false;

  final _formKey = GlobalKey<FormState>();

  SizedBox s10 = SizedBox(
    height: 10.w,
  );
  List<File> files = [];
  TextEditingController _phoneController = TextEditingController();
  TextEditingController _questionController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        _focusQuestion.unfocus();
        _focusPhone.unfocus();
      },
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: ProjectAppbar(
          title: "Консультация",
          isLeading: true,
        ),
        body: BlocListener<ConsultantScreenCubit, ConsultantScreenState>(
          listener: (context, state) {
            if (state is ConsultantLoadingScreenState) {
              Get.dialog(Center(child: CupertinoActivityIndicator()),
                  barrierColor: Colors.white.withOpacity(0.3));
            }
            if (state is ConsultantSuccessLoginScreenState) {
              if (Get.isDialogOpen!) {
                Get.back();
              }
              Get.back();
            }
          },
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.w),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(
                    height: 10.w,
                  ),
                  ProjectText(
                    text:
                        'Вы можете получить индивидуальную консультацию преподавателя посредством видео-конференц-связи.'
                        '\n\nОбратите внимание, что индивидуальная консультация преподавателя предполагает уточняющую углубленную консультацию по содержанию предметной области дисциплины.'
                        '\n\nОбщие вопросы по выполнению работ направляйте, используя сервис «Задать вопрос» в соответствующей дисциплине.',
                    textALign: TextAlign.left,
                    fontWeight: FontWeight.w500,
                    fontSize: 12,
                    color: ProjectColors.mainText,
                  ),
                  SizedBox(
                    height: 20.w,
                  ),
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        TextFormField(
                          controller: _phoneController,
                          focusNode: _focusPhone,
                          inputFormatters: [
                            TextInputMask(mask: ['\8 (999) 999 99 99'])
                          ],
                          validator: (val) => val!.isEmpty ? '' : null,
                          keyboardType: TextInputType.phone,
                          decoration: InputDecoration(
                            fillColor: Colors.white,
                            filled: true,
                            contentPadding: EdgeInsets.only(
                              top: 16.w,
                              left: 23.w,
                              right: 13.w,
                              bottom: 16.w,
                            ),
                            labelText: 'Телефон',
                            // errorMaxLines: 0,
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
                                  color: const Color.fromRGBO(240, 240, 240, 1),
                                  width: 1.w),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5.w),
                              borderSide: BorderSide(
                                  color: const Color.fromRGBO(240, 240, 240, 1),
                                  width: 1.w),
                            ),
                          ),
                          //controller: widget.controller, Для контроллер
                        ),
                        s10,
                        TextFormField(
                          focusNode: _focusQuestion,
                          controller: _questionController,
                          maxLines: 9,
                          validator: (val) => val!.isEmpty ? '' : null,
                          keyboardType: TextInputType.multiline,
                          decoration: InputDecoration(
                            errorText: null,
                            fillColor: Colors.white,
                            filled: true,
                            contentPadding: EdgeInsets.only(
                              top: 16.w,
                              left: 23.w,
                              right: 13.w,
                              bottom: 16.w,
                            ),
                            // errorMaxLines: 0,
                            labelText: 'Ваши вопросы',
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
                            enabledBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5.w),
                              borderSide: BorderSide(
                                  color: const Color.fromRGBO(240, 240, 240, 1),
                                  width: 1.w),
                            ),
                            errorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5.w),
                              borderSide: BorderSide(
                                  color: ProjectColors.red, width: 1.w),
                            ),
                            focusedErrorBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5.w),
                              borderSide: BorderSide(
                                  color: ProjectColors.red, width: 1.w),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(5.w),
                              borderSide: BorderSide(
                                  color: const Color.fromRGBO(240, 240, 240, 1),
                                  width: 1.w),
                            ),
                          ),
                        ),
                        if (isError) ...[
                          SizedBox(
                            height: 20.w,
                          ),
                          ProjectText(
                            text: 'Пожалуйста заполните все поля',
                            color: ProjectColors.red,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                          s10,
                        ],
                        if (files.isNotEmpty) ...[
                          SizedBox(
                            height: 15.w,
                          ),
                          Column(
                            children: List.generate(
                                files.length,
                                (index) => Column(
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            SizedBox(
                                              width: 300.w,
                                              child: ProjectText(
                                                text:
                                                    basename(files[index].path),
                                                fontSize: 16,
                                                fontWeight: FontWeight.w600,
                                                color: ProjectColors.mainText,
                                              ),
                                            ),
                                            GestureDetector(
                                              behavior:
                                                  HitTestBehavior.translucent,
                                              onTap: () {
                                                setState(() {
                                                  files.removeAt(index);
                                                });
                                              },
                                              child: SvgPicture.asset(
                                                ProjectIcons.close,
                                                color: ProjectColors.mainText,
                                                width: 22.w,
                                                height: 22.w,
                                              ),
                                            )
                                          ],
                                        ),
                                        SizedBox(
                                          height: 5.w,
                                        ),
                                      ],
                                    )),
                          ),
                          SizedBox(
                            height: 15.w,
                          ),
                        ],
                        s10,
                        SecondaryButton(
                            isSmall: false,
                            onPressed: addFiles,
                            text: 'Прикрепить файлы'),
                        s10,
                        PrimaryButton(
                          isSmall: false,
                          text: 'Отправить',
                          onPressed: () {
                            if (!_formKey.currentState!.validate()) {
                              setState(() {
                                isError = true;
                              });
                            } else {
                              BlocProvider.of<ConsultantScreenCubit>(context)
                                  .send(
                                      phone: this._phoneController.text,
                                      question: this._questionController.text,
                                      files: this.files);
                            }
                          },
                        ),
                        SizedBox(
                          height: 30.w,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> addFiles() async {
    List<PlatformFile>? result = await FilePicker.pickFiles();

    if (result != null && result.isNotEmpty) {
      setState(() {
        files.addAll(
          result.map((platformFile) => File(platformFile.path!)).toList(),
        );
      });
    }
  }
}
