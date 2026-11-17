import 'dart:developer';
// import 'package:appmetrica_plugin/appmetrica_plugin.dart';
import 'package:eticon_api/eticon_api.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:tusur_fdo/global_utils/project_colors.dart';
import 'package:tusur_fdo/global_utils/project_const.dart';
import 'package:tusur_fdo/global_utils/project_get_urls.dart';
import 'package:tusur_fdo/global_utils/project_icons.dart';
import 'package:tusur_fdo/global_utils/singletons/discipline_history_st.dart';
import 'package:tusur_fdo/global_widgets/project_text.dart';
import 'package:tusur_fdo/models/semester_model.dart';
import 'package:tusur_fdo/screens/consultant_screen/consultant_screen_provider.dart';
import 'package:tusur_fdo/screens/education_screen/widgets/discipline_body.dart';
import 'package:get/get_navigation/src/routes/transitions_type.dart' as tr;
import 'package:tusur_fdo/screens/web_view_screen/web_view_screen.dart';
// import 'package:url_launcher/url_launcher.dart';

class DisciplineContainer extends StatefulWidget {
  final DisciplineModel discipline;
  final Map<String, dynamic> qLink;
  final Map<String, dynamic> cLing;

  DisciplineContainer(
      {required this.discipline, required this.qLink, required this.cLing});

  @override
  _DisciplineContainerState createState() => _DisciplineContainerState();
}

class _DisciplineContainerState extends State<DisciplineContainer> {
  bool isOpen = false;
  int index = 0;
  Color dutyColor = Colors.grey;

  @override
  Widget build(BuildContext context) {
    switch (widget.discipline.duty) {
      case 0:
        dutyColor = ProjectColors.green;
        break;
      case 1:
        dutyColor = ProjectColors.red;
        break;
      default:
        dutyColor = Colors.grey;
        break;
    }
    return Container(
      margin: EdgeInsets.only(bottom: 12.w),
      padding: EdgeInsets.symmetric(horizontal: 10.w),
      decoration: BoxDecoration(
        color: ProjectColors.white,
        borderRadius: BorderRadius.circular(10.w),
      ),
      child: Column(
        children: [
          GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: () {
              if (!isOpen) {
                log(GetStorage().read(ProjectConsts.TAB_VIEW_INDEX).toString(),
                    name: "readIndex");
                int index =
                    GetStorage().read(ProjectConsts.TAB_VIEW_INDEX) ?? 0;
                DisciplineHistoryST.instance
                    .addDiscipline(widget.discipline.name!, index);
              }
              setState(() {
                isOpen = !isOpen;
              });
              log(isOpen.toString(), name: "OPENSTATUS");
            },
            child: Padding(
              padding: EdgeInsets.only(top: 13.w, bottom: 14.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    // mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        height: 12.w,
                        width: 12.w,
                        margin: EdgeInsets.only(top: 2.w),
                        decoration: BoxDecoration(
                          color: dutyColor,
                          shape: BoxShape.circle,
                        ),
                      ),
                      SizedBox(
                        width: 10.w,
                      ),
                      SizedBox(
                        width: 268.w,
                        child: ProjectText(
                          text: widget.discipline.name ?? 'Нет данных',
                          // text: 'Исследование операций и методы оптимизаций в экономике',
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                  SvgPicture.asset(
                    isOpen ? ProjectIcons.arrowUp : ProjectIcons.arrowDown,
                    width: 24.w,
                    height: 24.w,
                  )
                ],
              ),
            ),
          ),
          if (isOpen) ...[
            if (widget.discipline.duty == 4) ...[
              Container(
                height: 34.w,
                width: 325.w,
                margin: EdgeInsets.only(bottom: 10.w),
                padding: EdgeInsets.symmetric(vertical: 2.w, horizontal: 7.w),
                decoration: BoxDecoration(
                  color: ProjectColors.background,
                  borderRadius: BorderRadius.circular(8.w),
                ),
                child: FittedBox(
                  child: ProjectText(
                      text:
                          'Учебно-методическое обеспечение в данный момент\nнаходится в разработке',
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: ProjectColors.red,
                  ),
                ),
              ),
            ] else ...[
              Column(
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(vertical: 6.w),
                    decoration: BoxDecoration(
                      color: ProjectColors.background,
                      borderRadius: BorderRadius.circular(8.w),
                    ),
                    child: Center(
                      child: Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                              // Map<String, dynamic> map = {
                              //   "baseUrl": "https://mobile.study.tusur.ru/webviews/consultation.php/",
                              //   "queryies": [
                              //     'token',
                              //     'disc'
                              //   ]
                              // };
                              log(widget.cLing.toString(), name: 'MAP');
                              // AppMetrica.reportEvent('Консультации');
                              Get.to(
                                  () => WebViewScreen(
                                        url: get_url(
                                            map: widget.cLing,
                                            token: Api.token!,
                                            discipline_id:
                                                widget.discipline.id),
                                        isQR: false,
                                        title: "Консультация",
                                      ),
                                  popGesture: true,
                                  transition: tr.Transition.cupertino);
                            },
                            behavior: HitTestBehavior.translucent,
                            child: Row(
                              children: [
                                SizedBox(
                                  width: 33.w,
                                ),
                                SvgPicture.asset(
                                  ProjectIcons.consultant,
                                  width: 22.w,
                                  height: 22.w,
                                ),
                                SizedBox(
                                  width: 8.w,
                                ),
                                ProjectText(
                                  text: 'Консультации',
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: ProjectColors.blue,
                                ),
                                SizedBox(
                                  width: 17.w,
                                ),
                              ],
                            ),
                          ),
                          GestureDetector(
                            onTap: () {
                              // AppMetrica.reportEvent('Задать вопрос');
                              log(
                                  widget.qLink.toString() +
                                      Api.token! +
                                      "&" +
                                      "disc=" +
                                      widget.discipline.id!,
                                  name: "LINK QUESTON");
                              Get.to(
                                () => WebViewScreen(
                                  title: "Задать вопрос",
                                  url: get_url(
                                      map: widget.qLink,
                                      token: Api.token!,
                                      discipline_id: widget.discipline.id!),
                                  isQR: false,
                                ),
                                transition: tr.Transition.cupertino,
                                popGesture: true,
                              );
                            },
                            behavior: HitTestBehavior.translucent,
                            child: Row(
                              children: [
                                SizedBox(
                                  width: 17.w,
                                ),
                                SvgPicture.asset(
                                  ProjectIcons.question,
                                  width: 20.w,
                                  height: 20.w,
                                ),
                                SizedBox(
                                  width: 8.w,
                                ),
                                ProjectText(
                                  text: 'Задать вопрос',
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500,
                                  color: ProjectColors.blue,
                                ),
                                SizedBox(
                                  width: 33.w,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  SizedBox(
                    height: 15.w,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      GestureDetector(
                        behavior: HitTestBehavior.translucent,
                        onTap: () {
                          // AppMetrica.reportEvent('Аттестация');
                          setState(() {
                            index = 0;
                          });
                        },
                        child: ProjectText(
                          text: 'Аттестация',
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: index == 0
                              ? ProjectColors.blue
                              : ProjectColors.tabsText,
                        ),
                      ),
                      GestureDetector(
                        behavior: HitTestBehavior.translucent,
                        onTap: () {
                          // AppMetrica.reportEvent('Учебные материалы');
                          setState(() {
                            index = 1;
                          });
                        },
                        child: ProjectText(
                          text: 'Учебные материалы',
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: index == 1
                              ? ProjectColors.blue
                              : ProjectColors.tabsText,
                        ),
                      ),
                      GestureDetector(
                        behavior: HitTestBehavior.translucent,
                        onTap: () {
                          // AppMetrica.reportEvent('Описание дисциплины');
                          setState(() {
                            index = 2;
                          });
                        },
                        child: ProjectText(
                          text: 'Описание',
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                          color: index == 2
                              ? ProjectColors.blue
                              : ProjectColors.tabsText,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: index == 0 ? 15.w : 5.w,
                  ),
                  DisciplineBody(
                    id: index,
                    disciplineId: widget.discipline.id,
                    attestation: widget.discipline.attestation,
                    edu: widget.discipline.eduFiles,
                    description: widget.discipline.description,
                  ),
                ],
              ),
            ]
          ],
        ],
      ),
    );
  }
}
