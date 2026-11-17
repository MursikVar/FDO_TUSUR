// import 'package:eticon_api/eticon_api.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/painting.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:get/get.dart';
// import 'package:tusur_fdo/global_utils/project_colors.dart';
// import 'package:tusur_fdo/global_utils/project_icons.dart';
// import 'package:tusur_fdo/global_widgets/project_text.dart';
// import 'package:tusur_fdo/models/semester_model.dart';
// // import 'package:url_launcher/url_launcher.dart';
// import 'package:eticon_extension/eticon_extension.dart';
// import 'package:url_launcher/url_launcher.dart';

// class DisciplineBody extends StatefulWidget {
//   final int id;
//   final String? disciplineId;
//   final String? description;
//   final List<AttestationModel>? attestation;
//   final List<EduFilesModel>? edu;

//   DisciplineBody({required this.id, this.attestation, this.edu, this.description, required this.disciplineId});

//   @override
//   _DisciplineBodyState createState() => _DisciplineBodyState();
// }

// class _DisciplineBodyState extends State<DisciplineBody> {
//   @override
//   Widget build(BuildContext context) {
//     if (widget.id == 0) {
//       return Column(
//         children: [
//           Row(
//             children: [
//               SizedBox(
//                 width: 197.w,
//                 child: ProjectText(
//                   text: 'Аттестация',
//                   color: ProjectColors.helpText,
//                   fontWeight: FontWeight.w500,
//                   fontSize: 12,
//                 ),
//               ),
//               SizedBox(
//                 width: 74.w,
//                 child: ProjectText(
//                   text: 'Оценка',
//                   color: ProjectColors.helpText,
//                   fontWeight: FontWeight.w500,
//                   fontSize: 12,
//                 ),
//               ),
//               SizedBox(
//                 width: 53.w,
//                 child: ProjectText(
//                   text: 'Дата',
//                   color: ProjectColors.helpText,
//                   fontWeight: FontWeight.w500,
//                   fontSize: 12,
//                 ),
//               ),
//             ],
//           ),
//           SizedBox(
//             height: 2.w,
//           ),
//           if (widget.attestation != null)
//             Column(
//               children: _generateAttestationColumn(),
//             ),
//           // _getAttestationRow(
//           //     name: 'Контрольная работа 1 (К)',
//           //     grade: 'Зачет',
//           //     date: '21.09.21'),
//           // _getAttestationRow(
//           //     name: 'Лабораторная работа №1', grade: 'Зачет', date: '21.09.21'),
//           // _getAttestationRow(name: 'Экзамен (К)', grade: '5', date: '21.09.21'),
//           // _getAttestationRow(
//           //     name: 'Зачет', grade: 'Зачет', date: '21.09.21', isLast: true),
//         ],
//       );
//     }
//     if (widget.id == 1) {
//       return Column(
//         children: _generateMaterialsColumn(),
//       );
//     }
//     if (widget.id == 2) {
//       return Column(
//         children: [
//           SizedBox(
//             height: 10.w,
//           ),
//           ProjectText(
//             text: widget.description!,
//           ),
//           SizedBox(
//             height: 10.w,
//           ),
//         ],
//       );
//     }
//     return Container();
//   }

//   Widget _getAttestationRow({required String name, required String? grade, required String? date}) {
//     return Column(
//       children: [
//         SizedBox(
//           height: 8.w,
//         ),
//         Row(
//           children: [
//             SizedBox(
//               width: 197.w,
//               child: ProjectText(
//                 text: name,
//                 color: ProjectColors.mainText,
//                 fontWeight: FontWeight.w500,
//                 fontSize: 12,
//               ),
//             ),
//             SizedBox(
//               width: 74.w,
//               child: ProjectText(
//                 text: grade ?? '-',
//                 color: grade == null
//                     ? ProjectColors.helpText
//                     : grade == 'Незачтено' || grade == '2'
//                         ? ProjectColors.red
//                         : ProjectColors.green,
//                 fontWeight: FontWeight.w500,
//                 fontSize: 12,
//               ),
//             ),
//             SizedBox(
//               width: 53.w,
//               child: ProjectText(
//                 text: date == '01.01.70' ? '-' : date!,
//                 color: ProjectColors.helpText,
//                 fontWeight: FontWeight.w500,
//                 fontSize: 11,
//               ),
//             ),
//           ],
//         ),
//         SizedBox(
//           height: 5.w,
//         ),
//       ],
//     );
//   }

//   Widget _getMaterials({required String name, required String type, required String? url, String? bookId}) {
//     return Column(
//       children: [
//         SizedBox(
//           height: 10.w,
//         ),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 SizedBox(
//                   width: 271.w,
//                   child: ProjectText(
//                     text: name,
//                     fontSize: 12,
//                     fontWeight: FontWeight.w500,
//                     color: ProjectColors.mainText,
//                     textALign: TextAlign.left,
//                   ),
//                 ),
//                 SizedBox(
//                   height: 5.w,
//                 ),
//                 ProjectText(
//                   text: type,
//                   fontSize: 12,
//                   fontWeight: FontWeight.w500,
//                   color: ProjectColors.helpText,
//                 ),
//               ],
//             ),
//             url == null
//                 ? const SizedBox(
//                     width: 1,
//                     height: 1,
//                   )
//                 : GestureDetector(
//                     onTap: () async {
//                       // if (type == 'Электронный курс') {
//                         try {
//                           Get.dialog(
//                             Center(
//                               child: CupertinoActivityIndicator(),
//                             ),
//                             barrierDismissible: false,
//                           );
//                           Map<String, dynamic> response =
//                               await Api.get(method: 'get-course-link', isAuth: true, query: {
//                             'course_id': bookId,
//                           });
//                           Get.back();
//                           final Uri url_link = Uri.parse(response['link']);
//                           await launchUrl(url_link);
//                         } catch (e) {
//                           log(e.toString(), name: 'Error');
//                           Get.back();
//                           Get.rawSnackbar(
//                               messageText: ProjectText(
//                                 text: "Что-то пошло не так",
//                                 fontSize: 14,
//                                 fontWeight: FontWeight.w500,
//                                 color: ProjectColors.background,
//                               ),
//                               borderRadius: 15,
//                               barBlur: 7,
//                               duration: const Duration(seconds: 3),
//                               backgroundColor: Colors.grey.withOpacity(0.8),
//                               snackPosition: SnackPosition.TOP,
//                               margin: const EdgeInsets.all(10));
//                           print('Идите нахуй');
//                         }
//                       // } else {
//                       //   print(url);
//                       //   await launch(url);
//                       // }
//                     },
//                     behavior: HitTestBehavior.translucent,
//                     child: Padding(
//                       padding: EdgeInsets.symmetric(horizontal: 13.w, vertical: 5.w),
//                       child: SvgPicture.asset(
//                         ProjectIcons.link,
//                         width: 20.w,
//                         height: 20.w,
//                       ),
//                     ),
//                   ),
//           ],
//         ),
//         SizedBox(
//           height: 5.w,
//         ),
//         // if (!isLast)
//         //   Divider(
//         //     height: 1.w,
//         //     color: ProjectColors.background,
//         //   ),
//       ],
//     );
//   }

//   List<Widget> _generateAttestationColumn() {
//     List<Widget> res = [];
//     if (widget.attestation != null) {
//       for (int i = 0; i < widget.attestation!.length; i++) {
//         if (widget.attestation![i].name != null) {
//           if (res.isNotEmpty) {
//             res.add(
//               Divider(
//                 height: 1.w,
//                 color: ProjectColors.background,
//               ),
//             );
//           }
//           res.add(
//             _getAttestationRow(
//               name: widget.attestation![i].name!,
//               grade: widget.attestation![i].grade,
//               date: widget.attestation![i].date,
//             ),
//           );
//         }
//       }
//       res.add(
//         SizedBox(
//           height: 6.w,
//         ),
//       );
//     }
//     return res;
//   }

//   List<Widget> _generateMaterialsColumn() {
//     List<Widget> res = [];
//     if (widget.edu != null) {
//       for (int i = 0; i < widget.edu!.length; i++) {
//         if (res.isNotEmpty) {
//           res.add(
//             Divider(
//               height: 1.w,
//               color: ProjectColors.background,
//             ),
//           );
//         }
//         res.add(_getMaterials(
//             name: !widget.edu![i].author.isNullOrEmpty
//                 ? '${widget.edu![i].name} (${widget.edu![i].author})'
//                 : '${widget.edu![i].name}',
//             type: widget.edu![i].type!,
//             bookId: widget.edu![i].bookId,
//             url: widget.edu![i].url));
//       }
//       res.add(
//         SizedBox(
//           height: 5.w,
//         ),
//       );
//     }
//     return res;
//   }
// }


import 'dart:developer'; // 1. Добавлен импорт для функции log()
import 'package:eticon_api/eticon_api.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:tusur_fdo/global_utils/project_colors.dart';
import 'package:tusur_fdo/global_utils/project_icons.dart';
import 'package:tusur_fdo/global_widgets/project_text.dart';
import 'package:tusur_fdo/models/semester_model.dart';
import 'package:url_launcher/url_launcher.dart';
// import 'package:eticon_extension/eticon_extension.dart'; // УДАЛЕНО, так как пакета больше нет

class DisciplineBody extends StatefulWidget {
  final int id;
  final String? disciplineId;
  final String? description;
  final List<AttestationModel>? attestation;
  final List<EduFilesModel>? edu;

  // 2. Добавлен super.key и const, поля сделаны final
  const DisciplineBody({
    super.key,
    required this.id,
    this.attestation,
    this.edu,
    this.description,
    required this.disciplineId,
  });

  @override
  _DisciplineBodyState createState() => _DisciplineBodyState();
}

class _DisciplineBodyState extends State<DisciplineBody> {
  @override
  Widget build(BuildContext context) {
    if (widget.id == 0) {
      return Column(
        children: [
          Row(
            children: [
              SizedBox(
                width: 197.w,
                child:  ProjectText(
                  text: 'Аттестация',
                  color: ProjectColors.helpText,
                  fontWeight: FontWeight.w500,
                  fontSize: 12,
                ),
              ),
              SizedBox(
                width: 74.w,
                child:  ProjectText(
                  text: 'Оценка',
                  color: ProjectColors.helpText,
                  fontWeight: FontWeight.w500,
                  fontSize: 12,
                ),
              ),
              SizedBox(
                width: 53.w,
                child:  ProjectText(
                  text: 'Дата',
                  color: ProjectColors.helpText,
                  fontWeight: FontWeight.w500,
                  fontSize: 12,
                ),
              ),
            ],
          ),
          SizedBox(
            height: 2.w,
          ),
          if (widget.attestation != null)
            Column(
              children: _generateAttestationColumn(),
            ),
        ],
      );
    }
    if (widget.id == 1) {
      return Column(
        children: _generateMaterialsColumn(),
      );
    }
    if (widget.id == 2) {
      return Column(
        children: [
          SizedBox(
            height: 10.w,
          ),
          ProjectText(
            text: widget.description!,
          ),
          SizedBox(
            height: 10.w,
          ),
        ],
      );
    }
    return Container();
  }

  Widget _getAttestationRow({required String name, required String? grade, required String? date}) {
    return Column(
      children: [
        SizedBox(
          height: 8.w,
        ),
        Row(
          children: [
            SizedBox(
              width: 197.w,
              child: ProjectText(
                text: name,
                color: ProjectColors.mainText,
                fontWeight: FontWeight.w500,
                fontSize: 12,
              ),
            ),
            SizedBox(
              width: 74.w,
              child: ProjectText(
                text: grade ?? '-',
                color: grade == null
                    ? ProjectColors.helpText
                    : grade == 'Незачтено' || grade == '2'
                        ? ProjectColors.red
                        : ProjectColors.green,
                fontWeight: FontWeight.w500,
                fontSize: 12,
              ),
            ),
            SizedBox(
              width: 53.w,
              child: ProjectText(
                text: date == '01.01.70' ? '-' : date!,
                color: ProjectColors.helpText,
                fontWeight: FontWeight.w500,
                fontSize: 11,
              ),
            ),
          ],
        ),
        SizedBox(
          height: 5.w,
        ),
      ],
    );
  }

  Widget _getMaterials({required String name, required String type, required String? url, String? bookId}) {
    return Column(
      children: [
        SizedBox(
          height: 10.w,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 271.w,
                  child: ProjectText(
                    text: name,
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: ProjectColors.mainText,
                    textALign: TextAlign.left,
                  ),
                ),
                SizedBox(
                  height: 5.w,
                ),
                ProjectText(
                  text: type,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  color: ProjectColors.helpText,
                ),
              ],
            ),
            url == null
                ? const SizedBox(
                    width: 1,
                    height: 1,
                  )
                : GestureDetector(
                    onTap: () async {
                      try {
                        Get.dialog(
                          const Center(
                            child: CupertinoActivityIndicator(),
                          ),
                          barrierDismissible: false,
                        );
                        // 3. Убран параметр method: в вызове Api.get
                        Map<String, dynamic> response = await Api.get(
                          'get-course-link', 
                          isAuth: true, 
                          query: {'course_id': bookId},
                        );
                        Get.back();
                        final Uri url_link = Uri.parse(response['link']);
                        await launchUrl(url_link);
                      } catch (e) {
                        log(e.toString(), name: 'Error'); // Теперь log работает
                        Get.back();
                        Get.rawSnackbar(
                            messageText:  ProjectText(
                              text: "Что-то пошло не так",
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: ProjectColors.background,
                            ),
                            borderRadius: 15,
                            barBlur: 7,
                            duration: const Duration(seconds: 3),
                            backgroundColor: Colors.grey.withValues(alpha: 0.8), // Исправлен withOpacity
                            snackPosition: SnackPosition.TOP,
                            margin: const EdgeInsets.all(10));
                        log('Ошибка загрузки ссылки на курс'); // Убрал нецензурную лексику
                      }
                    },
                    behavior: HitTestBehavior.translucent,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 13.w, vertical: 5.w),
                      child: SvgPicture.asset(
                        ProjectIcons.link,
                        width: 20.w,
                        height: 20.w,
                      ),
                    ),
                  ),
          ],
        ),
        SizedBox(
          height: 5.w,
        ),
      ],
    );
  }

  List<Widget> _generateAttestationColumn() {
    List<Widget> res = [];
    if (widget.attestation != null) {
      for (int i = 0; i < widget.attestation!.length; i++) {
        if (widget.attestation![i].name != null) {
          if (res.isNotEmpty) {
            res.add(
              Divider(
                height: 1.w,
                color: ProjectColors.background,
              ),
            );
          }
          res.add(
            _getAttestationRow(
              name: widget.attestation![i].name!,
              grade: widget.attestation![i].grade,
              date: widget.attestation![i].date,
            ),
          );
        }
      }
      res.add(
        SizedBox(
          height: 6.w,
        ),
      );
    }
    return res;
  }

  List<Widget> _generateMaterialsColumn() {
    List<Widget> res = [];
    if (widget.edu != null) {
      for (int i = 0; i < widget.edu!.length; i++) {
        if (res.isNotEmpty) {
          res.add(
            Divider(
              height: 1.w,
              color: ProjectColors.background,
            ),
          );
        }
        // 4. Заменен isNullOrEmpty на стандартную проверку Dart
        bool hasAuthor = widget.edu![i].author != null && widget.edu![i].author!.isNotEmpty;
        res.add(_getMaterials(
            name: hasAuthor
                ? '${widget.edu![i].name} (${widget.edu![i].author})'
                : '${widget.edu![i].name}',
            type: widget.edu![i].type!,
            bookId: widget.edu![i].bookId,
            url: widget.edu![i].url));
      }
      res.add(
        SizedBox(
          height: 5.w,
        ),
      );
    }
    return res;
  }
}