// import 'dart:convert';
// import 'dart:developer';
// // import 'package:appmetrica_plugin/appmetrica_plugin.dart';
// import 'package:eticon_api/eticon_api.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_inappwebview/flutter_inappwebview.dart';
// import 'package:flutter_svg/flutter_svg.dart';
// import 'package:get/get.dart';
// import 'package:get_storage/get_storage.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:tusur_fdo/global_utils/project_colors.dart';
// import 'package:tusur_fdo/global_utils/project_const.dart';
// import 'package:tusur_fdo/global_utils/project_file_picker.dart';
// import 'package:tusur_fdo/global_utils/project_icons.dart';
// import 'package:tusur_fdo/global_utils/singletons/cubit_st.dart';
// import 'package:tusur_fdo/global_utils/singletons/discipline_history_st.dart';
// import 'package:tusur_fdo/global_widgets/base_container.dart';
// import 'package:tusur_fdo/global_widgets/buttons/primary_button.dart';
// import 'package:tusur_fdo/global_widgets/buttons/secondary_button.dart';
// import 'package:tusur_fdo/global_widgets/color_cupertino.dart';
// import 'package:tusur_fdo/global_widgets/project_appbar.dart';
// import 'package:tusur_fdo/global_widgets/project_text.dart';
// import 'package:tusur_fdo/models/curator_model.dart';
// import 'package:tusur_fdo/models/profile_model.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:tusur_fdo/screens/auth_screen/auth_screen_provider.dart';
// import 'package:tusur_fdo/screens/dashboard_screen/cubit/dashboard_screen_cubit.dart';
// import 'package:tusur_fdo/screens/dashboard_screen/cubit/dashboard_screen_state.dart';
// import 'package:tusur_fdo/screens/profile_screen/cubit/profile_screen_state.dart';
// import 'package:get/get_navigation/src/routes/transitions_type.dart' as tr;
// import 'package:url_launcher/url_launcher.dart';
// import 'cubit/profile_screen_cubit.dart';

// class ProfileScreen extends StatefulWidget {
//   ProfileModel person;

//   ProfileScreen({required this.person});

//   @override
//   _ProfileScreenState createState() => _ProfileScreenState();
// }

// class _ProfileScreenState extends State<ProfileScreen> {
//   Future<void>? _launched;
//   bool isOpen = false;

//   @override
//   void initState() {
//     log(widget.person.photo.toString(), name: 'photo');
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     String toLaunchBrowserUrl = 'https://tusur.ru/';
//     String baseUrl = 'https://mobile.study.tusur.ru/';
//     Map<String, dynamic>? body;
//     return Scaffold(
//       appBar: ProjectAppbar(
//         title: "Профиль",
//         isLeading: true,
//       ),
//       body: BlocListener<ProfileScreenCubit, ProfileScreenState>(
//         listener: (context, state) {
//           if (state is ProfileScreenLoadingState) {
//             Get.dialog(Center(child: CupertinoActivityIndicator()),
//                 barrierColor: Colors.white.withOpacity(0.3));
//           }
//           if (state is ProfileScreenLoadedState) {
//             Get.back();
//             setState(() {
//               widget.person.photo = state.photo;
//             });
//           }
//         },
//         child: SingleChildScrollView(
//           padding: EdgeInsets.symmetric(horizontal: 15.w),
//           child: Column(
//             children: [
//               SizedBox(
//                 height: 15.w,
//               ),
//               Container(
//                 width: 345.w,
//                 margin: EdgeInsets.symmetric(vertical: 5.w),
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(10.w),
//                   color: ProjectColors.white,
//                 ),
//                 child: Column(
//                   children: [
//                     SizedBox(
//                       height: 20.w,
//                     ),
//                     Row(
//                       children: [
//                         SizedBox(
//                           width: 15.w,
//                         ),
//                         GestureDetector(
//                           onTap: () async {
//                             body = await ProjectPickerFile()
//                                 .uploadFile(ImageSource.gallery);
//                             setState(() {
//                               BlocProvider.of<ProfileScreenCubit>(context)
//                                   .getData(body!);
//                             });
//                           },
//                           child: widget.person.photo == null ||
//                                   widget.person.photo == ''
//                               ? Container(
//                                   width: 70.w,
//                                   height: 70.w,
//                                   child: CircleAvatar(
//                                     backgroundColor: ProjectColors.background,
//                                     child: Image.asset(
//                                       ProjectIcons.avatar,
//                                     ),
//                                   ),
//                                 )
//                               : Stack(alignment: Alignment.topRight, children: [
//                                   Container(
//                                     width: 70.w,
//                                     height: 70.w,
//                                     child: CircleAvatar(
//                                       backgroundColor: Colors.grey,
//                                       backgroundImage: NetworkImage(
//                                           baseUrl + widget.person.photo!),
//                                     ),
//                                   ),
//                                   GestureDetector(
//                                     onTap: () async {
//                                       Api.get(
//                                           method: 'photo-delete',
//                                           isAuth: true,
//                                           testMode: true);
//                                       Get.back();
//                                     },
//                                     child: Container(
//                                       decoration: BoxDecoration(
//                                           color: ProjectColors.background,
//                                           borderRadius:
//                                               BorderRadius.circular(10.0.w)),
//                                       child: Icon(
//                                         Icons.close,
//                                         size: 20.w,
//                                         color: Colors.black54,
//                                       ),
//                                     ),
//                                   )
//                                 ]),
//                         ),
//                         SizedBox(
//                           width: 20.w,
//                         ),
//                         Flexible(
//                             child: ProjectText(
//                           text: '${widget.person.fio}',
//                           fontSize: 19,
//                           fontWeight: FontWeight.w600,
//                         )),
//                         SizedBox(
//                           width: 19.w,
//                         ),
//                       ],
//                     ),
//                     SizedBox(
//                       height: 20.w,
//                     ),
//                   ],
//                 ),
//               ),
//               SizedBox(height: 10.w),
//               BaseContainer(
//                 child: Padding(
//                   padding: EdgeInsets.symmetric(horizontal: 15.w),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       SizedBox(
//                         height: 12.w,
//                       ),
//                       ProjectText(
//                         text: 'Личные данные',
//                         fontSize: 18,
//                         fontWeight: FontWeight.w600,
//                         color: ProjectColors.headerText,
//                         textALign: TextAlign.start,
//                       ),
//                       SizedBox(height: 5.w),
//                       headAndDescriptionText(
//                           'Дата рождения', widget.person.birthday),
//                       headAndDescriptionText(
//                           'Образование', widget.person.education),
//                       SizedBox(
//                         height: 15.w,
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//               SizedBox(height: 10.w),
//               BaseContainer(
//                 child: Padding(
//                   padding: EdgeInsets.symmetric(horizontal: 15.w),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       SizedBox(
//                         height: 12.w,
//                       ),
//                       ProjectText(
//                         text: 'Контакты',
//                         fontSize: 18,
//                         fontWeight: FontWeight.w600,
//                         color: ProjectColors.headerText,
//                         textALign: TextAlign.start,
//                       ),
//                       SizedBox(height: 5.w),
//                       headAndDescriptionText(
//                           'Почтовый адрес', widget.person.address),
//                       widget.person.intAddress!.length > 3
//                           ? headAndDescriptionText(
//                               'Международный адрес', widget.person.intAddress)
//                           : Container(),
//                       headAndDescriptionText('E-mail', widget.person.email),
//                       SizedBox(height: 15.w)
//                     ],
//                   ),
//                 ),
//               ),
//               SizedBox(height: 10.w),
//               BaseContainer(
//                 child: Padding(
//                   padding: EdgeInsets.symmetric(horizontal: 15.w),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       SizedBox(
//                         height: 12.w,
//                       ),
//                       ProjectText(
//                         text: 'Учебные данные',
//                         fontSize: 18,
//                         fontWeight: FontWeight.w600,
//                         color: ProjectColors.headerText,
//                         textALign: TextAlign.start,
//                       ),
//                       SizedBox(height: 5.w),
//                       headAndDescriptionText('Кафедра', widget.person.kafedra),
//                       headAndDescriptionText(
//                           'Направление подготовки', widget.person.direction),
//                       headAndDescriptionText('Группа', widget.person.group),
//                       headAndDescriptionText('Курс', widget.person.course),
//                       headAndDescriptionText(
//                           'Учебный план', widget.person.eduPlan),
//                       headAndDescriptionText(
//                           'Код варианта', widget.person.variantCode.toString()),
//                       headAndDescriptionText('Регион', widget.person.region),
//                       headAndDescriptionText('Куратор', widget.person.manager),
//                       headAndDescriptionText('Договор', widget.person.contract),
//                       headAndDescriptionText('Стоимость обучения за год',
//                           widget.person.eduCost.toString()),
//                       headAndDescriptionText('Студ. билет / Зач. книжка',
//                           widget.person.studentBook),
//                       SizedBox(height: 15.w),
//                     ],
//                   ),
//                 ),
//               ),
//               SizedBox(
//                 height: 10.w,
//               ),
//               isOpen == false
//                   ? GestureDetector(
//                       onTap: () {
//                         setState(() {
//                           isOpen = !isOpen;
//                         });
//                       },
//                       child: BaseContainer(
//                         child: Padding(
//                           padding: EdgeInsets.only(
//                               top: 19.w, bottom: 18.w, left: 15.w),
//                           child: Column(
//                             children: [
//                               Row(
//                                 children: [
//                                   ProjectText(
//                                     text: 'Помощь',
//                                     fontSize: 18,
//                                     fontWeight: FontWeight.w600,
//                                   ),
//                                   SizedBox(
//                                     width: 218.w,
//                                   ),
//                                   SvgPicture.asset(
//                                     ProjectIcons.arrowDown,
//                                     width: 24.w,
//                                     height: 24.w,
//                                   ),
//                                 ],
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                     )
//                   : BaseContainer(
//                       child: Padding(
//                       padding:
//                           EdgeInsets.only(top: 19.w, bottom: 18.w, left: 15.w),
//                       child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             GestureDetector(
//                               onTap: () {
//                                 setState(() {
//                                   isOpen = !isOpen;
//                                 });
//                               },
//                               child: Container(
//                                 color: Colors.white,
//                                 child: Row(
//                                   children: [
//                                     ProjectText(
//                                       text: 'Помощь',
//                                       fontSize: 18,
//                                       fontWeight: FontWeight.w600,
//                                     ),
//                                     SizedBox(
//                                       width: 218.w,
//                                     ),
//                                     SvgPicture.asset(
//                                       ProjectIcons.arrowUp,
//                                       width: 24.w,
//                                       height: 24.w,
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                             SizedBox(
//                               height: 10.w,
//                             ),
//                             Row(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Padding(
//                                   padding: EdgeInsets.only(top: 5.w),
//                                   child: Container(
//                                     width: 60.w,
//                                     height: 60.w,
//                                     decoration: BoxDecoration(
//                                         borderRadius:
//                                             BorderRadius.circular(100),
//                                         image: DecorationImage(
//                                             alignment: Alignment.topCenter,
//                                             fit: BoxFit.cover,
//                                             image: MemoryImage(base64Decode(
//                                                 widget.person.curatorEdu!
//                                                     .photo!)))),
//                                   ),
//                                 ),
//                                 SizedBox(
//                                   width: 10.w,
//                                 ),
//                                 helpInfoCurators('По учебным вопросам:',
//                                     widget.person.curatorEdu!),
//                               ],
//                             ),
//                             SizedBox(
//                               height: 20.w,
//                             ),
//                             Row(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Padding(
//                                   padding: EdgeInsets.only(top: 5.w),
//                                   child: Container(
//                                     width: 60.w,
//                                     height: 60.w,
//                                     decoration: BoxDecoration(
//                                         borderRadius:
//                                             BorderRadius.circular(100),
//                                         image: DecorationImage(
//                                           alignment: Alignment.topCenter,
//                                           fit: BoxFit.cover,
//                                           image: NetworkImage(
//                                               widget.person.curatorPay!.photo!),
//                                         )),
//                                   ),
//                                 ),
//                                 SizedBox(
//                                   width: 10.w,
//                                 ),
//                                 helpInfoCurators(
//                                     'По общим и финансовым вопросам: ',
//                                     widget.person.curatorPay!),
//                               ],
//                             ),
//                             SizedBox(
//                               height: 30.w,
//                             ),
//                             ProjectText(
//                               text: 'Техническая поддержка',
//                               fontWeight: FontWeight.w600,
//                               fontSize: 14.w,
//                             ),
//                             SizedBox(
//                               height: 5.w,
//                             ),
//                             Row(
//                               children: [
//                                 SvgPicture.asset(
//                                   ProjectIcons.email,
//                                   width: 14.w,
//                                   height: 14.w,
//                                 ),
//                                 SizedBox(
//                                   width: 7.w,
//                                 ),
//                                 GestureDetector(
//                                     onTap: () {
//                                       _launchInBrowser(
//                                           'mailto:${widget.person.supportEmail}');
//                                     },
//                                     child: ProjectText(
//                                       text: '${widget.person.supportEmail}',
//                                       color: ProjectColors.blue,
//                                       fontSize: 14.w,
//                                     )),
//                               ],
//                             ),
//                             SizedBox(
//                               height: 5.w,
//                             ),
//                             Row(
//                               children: [
//                                 SvgPicture.asset(
//                                   ProjectIcons.phone,
//                                   width: 14.w,
//                                   height: 14.w,
//                                 ),
//                                 SizedBox(
//                                   width: 7.w,
//                                 ),
//                                 GestureDetector(
//                                     onTap: () {
//                                       _launchInBrowser(
//                                           'tel://${widget.person.supportPhone}');
//                                     },
//                                     child: ProjectText(
//                                       text: '${widget.person.supportPhone}',
//                                       color: ProjectColors.blue,
//                                       fontSize: 14.w,
//                                     )),
//                               ],
//                             ),
//                             SizedBox(
//                               height: 30.w,
//                             ),
//                             ProjectText(
//                               text: 'Гид студента',
//                               fontWeight: FontWeight.w600,
//                               fontSize: 14.w,
//                             ),
//                             SizedBox(
//                               height: 5.w,
//                             ),
//                             GestureDetector(
//                               onTap: () {
//                                 _launchInBrowser(widget.person.studentGuide);
//                               },
//                               child: ProjectText(
//                                 text: 'Перейти',
//                                 color: ProjectColors.blue,
//                                 fontSize: 14.w,
//                               ),
//                             ),
//                             SizedBox(
//                               height: 25.w,
//                             ),
//                           ]),
//                     )),
//               SizedBox(height: 20.w),
//               PrimaryButton(
//                   isSmall: false,
//                   onPressed: () {
//                     // AppMetrica.reportEvent('Подача заявления');
//                     setState(() {
//                       _launched = _launchInBrowser(widget.person.document);
//                     });
//                   },
//                   text: 'Подать заявление'),
//               SizedBox(height: 10.w),
//               SecondaryButton(
//                   isSmall: false,
//                   onPressed: () {
//                     Get.dialog(Center(
//                       child: Container(
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(20),
//                           color: ProjectColors.white,
//                         ),
//                         width: 345.w,
//                         height: 180.w,
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             SizedBox(height: 20.w),
//                             Flexible(
//                               fit: FlexFit.loose,
//                               child: Padding(
//                                 padding:
//                                     EdgeInsets.only(left: 26.w, right: 27.w),
//                                 child: ProjectText(
//                                   text: 'Вы точно хотите выйти из профиля?',
//                                   textALign: TextAlign.center,
//                                   fontSize: 18,
//                                 ),
//                               ),
//                             ),
//                             SizedBox(height: 35.w),
//                             Padding(
//                               padding: EdgeInsets.symmetric(horizontal: 22.w),
//                               child: Row(
//                                 children: [
//                                   GestureDetector(
//                                     behavior: HitTestBehavior.translucent,
//                                     onTap: () {
//                                       // AppMetrica.reportEvent(
//                                       //     'Выход из профиля');
//                                       setState(() {
//                                         Api.post(
//                                             method: 'logout',
//                                             body: {},
//                                             testMode: true,
//                                             isAuth: true);
//                                         Api.setToken('');
//                                         cleanCash();
//                                         DisciplineHistoryST.instance
//                                             .clearHistory();
//                                         CubitST.instance.clearCubits();
//                                         Get.offAll(
//                                             () => const AuthScreenProvider(),
//                                             transition:
//                                                 tr.Transition.cupertino);
//                                       });
//                                     },
//                                     child: Container(
//                                       decoration: BoxDecoration(
//                                         color: ProjectColors.blue,
//                                         borderRadius:
//                                             BorderRadius.circular(6.w),
//                                       ),
//                                       width: 140.w,
//                                       height: 55.w,
//                                       child: Center(
//                                         child: ProjectText(
//                                           text: 'Да',
//                                           fontSize: 18,
//                                           fontWeight: FontWeight.w600,
//                                           color: ProjectColors.white,
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                   SizedBox(
//                                     width: 21.w,
//                                   ),
//                                   GestureDetector(
//                                     behavior: HitTestBehavior.translucent,
//                                     onTap: () {
//                                       Get.back();
//                                     },
//                                     child: Container(
//                                       decoration: BoxDecoration(
//                                         color: Colors.transparent,
//                                         border: Border.all(
//                                             color: ProjectColors.blue,
//                                             width: 1.w),
//                                         borderRadius:
//                                             BorderRadius.circular(6.w),
//                                       ),
//                                       width: 140.w,
//                                       height: 55.w,
//                                       child: Center(
//                                         child: ProjectText(
//                                           text: 'Нет',
//                                           fontSize: 18,
//                                           fontWeight: FontWeight.w600,
//                                           color: ProjectColors.blue,
//                                         ),
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             )
//                           ],
//                         ),
//                       ),
//                     ));
//                   },
//                   text: 'Выйти из профиля'),
//               SizedBox(height: 20.w),
//               TextButton(
//                 onPressed: () {
//                   Get.dialog(Center(
//                     child: Container(
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(20),
//                         color: ProjectColors.white,
//                       ),
//                       width: 345.w,
//                       height: 180.w,
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           SizedBox(height: 20.w),
//                           Flexible(
//                             fit: FlexFit.loose,
//                             child: Padding(
//                               padding:
//                               EdgeInsets.only(left: 26.w, right: 27.w),
//                               child: ProjectText(
//                                 text: 'Внимание, удаление профиля не позволит пользоваться приложением, продолжить ?',
//                                 textALign: TextAlign.center,
//                                 fontSize: 18,
//                               ),
//                             ),
//                           ),
//                           SizedBox(height: 20.w),
//                           Padding(
//                             padding: EdgeInsets.symmetric(horizontal: 22.w),
//                             child: Row(
//                               children: [
//                                 GestureDetector(
//                                   behavior: HitTestBehavior.translucent,
//                                   onTap: () {
//                                     setState(() {
//                                       Api.post(
//                                           method: 'delete-account',
//                                           body: {},
//                                           testMode: true,
//                                           isAuth: true);
//                                       Api.setToken('');
//                                       cleanCash();
//                                       DisciplineHistoryST.instance.clearHistory();
//                                       CubitST.instance.clearCubits();
//                                       Get.offAll(() => const AuthScreenProvider(),
//                                           transition: tr.Transition.cupertino);
//                                     });
//                                   },
//                                   child: Container(
//                                     decoration: BoxDecoration(
//                                       color: ProjectColors.blue,
//                                       borderRadius:
//                                       BorderRadius.circular(6.w),
//                                     ),
//                                     width: 140.w,
//                                     height: 55.w,
//                                     child: Center(
//                                       child: ProjectText(
//                                         text: 'Да',
//                                         fontSize: 18,
//                                         fontWeight: FontWeight.w600,
//                                         color: ProjectColors.white,
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                                 SizedBox(
//                                   width: 21.w,
//                                 ),
//                                 GestureDetector(
//                                   behavior: HitTestBehavior.translucent,
//                                   onTap: () {
//                                     Get.back();
//                                   },
//                                   child: Container(
//                                     decoration: BoxDecoration(
//                                       color: Colors.transparent,
//                                       border: Border.all(
//                                           color: ProjectColors.blue,
//                                           width: 1.w),
//                                       borderRadius:
//                                       BorderRadius.circular(6.w),
//                                     ),
//                                     width: 140.w,
//                                     height: 55.w,
//                                     child: Center(
//                                       child: ProjectText(
//                                         text: 'Нет',
//                                         fontSize: 18,
//                                         fontWeight: FontWeight.w600,
//                                         color: ProjectColors.blue,
//                                       ),
//                                     ),
//                                   ),
//                                 ),
//                               ],
//                             ),
//                           )
//                         ],
//                       ),
//                     ),
//                   ));
//                 },
//                 child: ProjectText(
//                   text: 'Удалить профиль',
//                   fontSize: 14,
//                   fontWeight: FontWeight.w500,
//                   color: ProjectColors.blue,
//                 ),
//               ),
//               SizedBox(height: 35.w),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget contactsWidget(String text, String icon, bool isSocial) {
//     if (isSocial == false) {
//       return Row(
//         children: [
//           Padding(
//             padding: EdgeInsets.only(left: 1.17.w, top: 2.14.w),
//             child: SvgPicture.asset(
//               icon,
//               color: ProjectColors.iconHelp,
//               width: 11.67.w,
//               height: 11.67.w,
//             ),
//           ),
//           SizedBox(
//             width: 8.17.w,
//           ),
//           ProjectText(
//             text: '${text}',
//             color: ProjectColors.blue,
//             fontSize: 11,
//           ),
//         ],
//       );
//     } else {
//       return GestureDetector(
//         onTap: () {
//           Clipboard.setData(ClipboardData(text: text));
//           Get.rawSnackbar(
//               messageText: ProjectText(
//                 text: "Текст скопирован",
//                 fontSize: 14,
//                 fontWeight: FontWeight.w500,
//                 color: ProjectColors.background,
//               ),
//               borderRadius: 15,
//               barBlur: 7,
//               duration: const Duration(seconds: 3),
//               backgroundColor: Colors.grey.withOpacity(0.8),
//               snackPosition: SnackPosition.TOP,
//               margin: const EdgeInsets.all(10));
//         },
//         child: Row(
//           children: [
//             Padding(
//               padding: EdgeInsets.only(left: 1.17.w, top: 2.14.w),
//               child: SvgPicture.asset(
//                 ProjectIcons.whatsApp,
//                 color: ProjectColors.iconHelp,
//                 width: 11.67.w,
//                 height: 11.67.w,
//               ),
//             ),
//             SizedBox(
//               width: 5.w,
//             ),
//             Padding(
//               padding: EdgeInsets.only(top: 2.14.w),
//               child: SvgPicture.asset(
//                 ProjectIcons.telegram,
//                 color: ProjectColors.iconHelp,
//                 width: 11.67.w,
//                 height: 11.67.w,
//               ),
//             ),
//             SizedBox(
//               width: 5.w,
//             ),
//             Padding(
//               padding: EdgeInsets.only(top: 2.14.w),
//               child: SvgPicture.asset(
//                 ProjectIcons.viber,
//                 color: ProjectColors.iconHelp,
//                 width: 11.67.w,
//                 height: 11.67.w,
//               ),
//             ),
//             SizedBox(
//               width: 8.17.w,
//             ),
//             ProjectText(
//               text: '${text}',
//               color: ProjectColors.blue,
//               fontSize: 11,
//             ),
//           ],
//         ),
//       );
//     }
//   }

//   Widget helpInfoCurators(String text, CuratorModel curatorModel) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         ProjectText(
//           text: text,
//           color: ProjectColors.helpText,
//           fontSize: 11.w,
//         ),
//         SizedBox(
//           height: 5.w,
//         ),
//         ProjectText(
//           text:
//               '${curatorModel.lastName}\n${curatorModel.firstName} ${curatorModel.secondName}',
//           fontWeight: FontWeight.w600,
//           fontSize: 14.w,
//         ),
//         SizedBox(
//           height: 6.w,
//         ),
//         ProjectText(
//           text: 'Контакты',
//           color: ProjectColors.helpText,
//           fontSize: 11.w,
//         ),
//         SizedBox(height: 4.w),
//         GestureDetector(
//             onTap: () {
//               _launchInBrowser('mailto:${curatorModel.email}');
//             },
//             child: contactsWidget(
//                 '${curatorModel.email}', ProjectIcons.email, false)),
//         SizedBox(
//           height: 5.w,
//         ),
//         GestureDetector(
//             onTap: () {
//               _launchInBrowser(
//                   'tel:${curatorModel.phoneHot!.replaceAll(' ', '')}');
//             },
//             child: contactsWidget(
//                 "${curatorModel.phoneHot!} вн. ${curatorModel.phoneInternal}",
//                 ProjectIcons.phone,
//                 false)),
//         SizedBox(
//           height: 5.w,
//         ),
//         GestureDetector(
//             onTap: () {
//               _launchInBrowser(
//                   'tel:${curatorModel.phone!.replaceAll(' ', '')}');
//             },
//             child: contactsWidget(
//                 '${curatorModel.phone}', ProjectIcons.phone, false)),
//         SizedBox(
//           height: 4.w,
//         ),
//         curatorModel.skype != null && curatorModel.skype != ''
//             ? GestureDetector(
//                 onTap: () {
//                   launch('skype://' + curatorModel.skype!.replaceAll(' ', ''));
//                 },
//                 child: contactsWidget(
//                     '${curatorModel.skype}', ProjectIcons.skype, false))
//             : SizedBox(),
//         SizedBox(
//           height: 4.w,
//         ),
//         curatorModel.social != null && curatorModel.social != ''
//             ? contactsWidget(
//                 '${curatorModel.social}', ProjectIcons.whatsApp, true)
//             : SizedBox(),
//       ],
//     );
//   }

//   Future<void> _launchInBrowser(String? url) async {
//     final Uri url_link = Uri.parse(url!);
//     if (await canLaunchUrl(url_link)) {
//       await launchUrl(url_link,
//           mode: LaunchMode.platformDefault,
//           // webViewConfiguration: const WebViewConfiguration(headers: <String, String>{'my_header_key': 'my_header_value'}),
//           webOnlyWindowName: "site"
//           // forceSafariVC: false,
//           // forceWebView: false,
//           // headers: <String, String>{'my_header_key': 'my_header_value'}
//       );
//     } else {
//       throw 'Could not launch $url';
//     }
//   }

//   Widget personalDataText(String? text, double size, Color color) {
//     if (text == 'null' || text == null) {
//       text = '-';
//     }
//     return ProjectText(
//       text: text,
//       fontSize: size,
//       color: color,
//     );
//   }

//   Widget headAndDescriptionText(String? mainText, String? descripText) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         SizedBox(height: 5.w),
//         personalDataText(mainText, 11, ProjectColors.helpText),
//         SizedBox(height: 3.w),
//         personalDataText(descripText, 12, ProjectColors.descBlack),
//       ],
//     );
//   }

//   void cleanCash() {
//     GetStorage().remove(ProjectConsts.DASHBOARD_JSON);
//     GetStorage().remove(ProjectConsts.EDUCATION_JSON);
//     GetStorage().remove(ProjectConsts.PAYMENT_JSON);
//     GetStorage().remove(ProjectConsts.EVENT_JSON);
//   }
// }

import 'dart:convert';
import 'dart:developer';
// import 'package:appmetrica_plugin/appmetrica_plugin.dart';
import 'package:eticon_api/eticon_api.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_inappwebview/flutter_inappwebview.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tusur_fdo/global_utils/project_colors.dart';
import 'package:tusur_fdo/global_utils/project_const.dart';
import 'package:tusur_fdo/global_utils/project_file_picker.dart';
import 'package:tusur_fdo/global_utils/project_icons.dart';
import 'package:tusur_fdo/global_utils/singletons/cubit_st.dart';
import 'package:tusur_fdo/global_utils/singletons/discipline_history_st.dart';
import 'package:tusur_fdo/global_widgets/base_container.dart';
import 'package:tusur_fdo/global_widgets/buttons/primary_button.dart';
import 'package:tusur_fdo/global_widgets/buttons/secondary_button.dart';
import 'package:tusur_fdo/global_widgets/color_cupertino.dart';
import 'package:tusur_fdo/global_widgets/project_appbar.dart';
import 'package:tusur_fdo/global_widgets/project_text.dart';
import 'package:tusur_fdo/models/curator_model.dart';
import 'package:tusur_fdo/models/profile_model.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tusur_fdo/screens/auth_screen/auth_screen_provider.dart';
import 'package:tusur_fdo/screens/dashboard_screen/cubit/dashboard_screen_cubit.dart';
import 'package:tusur_fdo/screens/dashboard_screen/cubit/dashboard_screen_state.dart';
import 'package:tusur_fdo/screens/profile_screen/cubit/profile_screen_state.dart';
import 'package:get/get_navigation/src/routes/transitions_type.dart' as tr;
import 'package:url_launcher/url_launcher.dart';
import 'cubit/profile_screen_cubit.dart';

class ProfileScreen extends StatefulWidget {
  final ProfileModel person;

  const ProfileScreen({super.key, required this.person});

  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  Future<void>? _launched;
  bool isOpen = false;

  @override
  void initState() {
    log(widget.person.photo.toString(), name: 'photo');
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    String baseUrl = 'https://mobile.study.tusur.ru/';
    Map<String, dynamic>? body;

    return Scaffold(
      appBar: ProjectAppbar(
        title: "Профиль",
        isLeading: true,
      ),
      body: BlocListener<ProfileScreenCubit, ProfileScreenState>(
        listener: (context, state) {
          if (state is ProfileScreenLoadingState) {
            Get.dialog(Center(child: CupertinoActivityIndicator()),
                barrierColor: Colors.white
                    .withValues(alpha: 0.3)); // Исправлен withOpacity
          }
          if (state is ProfileScreenLoadedState) {
            Get.back();
            setState(() {
              widget.person.photo = state.photo;
            });
          }
        },
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Column(
            children: [
              SizedBox(
                height: 15.w,
              ),
              Container(
                width: 345.w,
                margin: EdgeInsets.symmetric(vertical: 5.w),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10.w),
                  color: ProjectColors.white,
                ),
                child: Column(
                  children: [
                    SizedBox(
                      height: 20.w,
                    ),
                    Row(
                      children: [
                        SizedBox(
                          width: 15.w,
                        ),
                        GestureDetector(
                          onTap: () async {
                            body = await ProjectPickerFile()
                                .uploadFile(ImageSource.gallery);
                            setState(() {
                              if (body != null) {
                                BlocProvider.of<ProfileScreenCubit>(context)
                                    .getData(body!);
                              }
                            });
                          },
                          child: widget.person.photo == null ||
                                  widget.person.photo == ''
                              ? Container(
                                  width: 70.w,
                                  height: 70.w,
                                  child: CircleAvatar(
                                    backgroundColor: ProjectColors.background,
                                    child: Image.asset(
                                      ProjectIcons.avatar,
                                    ),
                                  ),
                                )
                              : Stack(alignment: Alignment.topRight, children: [
                                  Container(
                                    width: 70.w,
                                    height: 70.w,
                                    child: CircleAvatar(
                                      backgroundColor: Colors.grey,
                                      backgroundImage: NetworkImage(
                                          baseUrl + widget.person.photo!),
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () async {
                                      // eticon_api 2.x: убран method:
                                      await Api.get('photo-delete',
                                          isAuth: true, testMode: true);
                                      Get.back();
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                          color: ProjectColors.background,
                                          borderRadius:
                                              BorderRadius.circular(10.0.w)),
                                      child: Icon(
                                        Icons.close,
                                        size: 20.w,
                                        color: Colors.black54,
                                      ),
                                    ),
                                  )
                                ]),
                        ),
                        SizedBox(
                          width: 20.w,
                        ),
                        Flexible(
                            child: ProjectText(
                          text: '${widget.person.fio}',
                          fontSize: 19,
                          fontWeight: FontWeight.w600,
                        )),
                        SizedBox(
                          width: 19.w,
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 20.w,
                    ),
                  ],
                ),
              ),
              SizedBox(height: 10.w),
              BaseContainer(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 12.w,
                      ),
                      ProjectText(
                        text: 'Личные данные',
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: ProjectColors.headerText,
                        textALign: TextAlign.start,
                      ),
                      SizedBox(height: 5.w),
                      headAndDescriptionText(
                          'Дата рождения', widget.person.birthday),
                      headAndDescriptionText(
                          'Образование', widget.person.education),
                      SizedBox(
                        height: 15.w,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 10.w),
              BaseContainer(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 12.w,
                      ),
                      ProjectText(
                        text: 'Контакты',
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: ProjectColors.headerText,
                        textALign: TextAlign.start,
                      ),
                      SizedBox(height: 5.w),
                      headAndDescriptionText(
                          'Почтовый адрес', widget.person.address),
                      (widget.person.intAddress != null &&
                              widget.person.intAddress!.length > 3)
                          ? headAndDescriptionText(
                              'Международный адрес', widget.person.intAddress)
                          : Container(),
                      headAndDescriptionText('E-mail', widget.person.email),
                      SizedBox(height: 15.w)
                    ],
                  ),
                ),
              ),
              SizedBox(height: 10.w),
              BaseContainer(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 15.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 12.w,
                      ),
                      ProjectText(
                        text: 'Учебные данные',
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: ProjectColors.headerText,
                        textALign: TextAlign.start,
                      ),
                      SizedBox(height: 5.w),
                      headAndDescriptionText('Кафедра', widget.person.kafedra),
                      headAndDescriptionText(
                          'Направление подготовки', widget.person.direction),
                      headAndDescriptionText('Группа', widget.person.group),
                      headAndDescriptionText('Курс', widget.person.course),
                      headAndDescriptionText(
                          'Учебный план', widget.person.eduPlan),
                      headAndDescriptionText(
                          'Код варианта', widget.person.variantCode.toString()),
                      headAndDescriptionText('Регион', widget.person.region),
                      headAndDescriptionText('Куратор', widget.person.manager),
                      headAndDescriptionText('Договор', widget.person.contract),
                      headAndDescriptionText('Стоимость обучения за год',
                          widget.person.eduCost.toString()),
                      headAndDescriptionText('Студ. билет / Зач. книжка',
                          widget.person.studentBook),
                      SizedBox(height: 15.w),
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: 10.w,
              ),
              isOpen == false
                  ? GestureDetector(
                      onTap: () {
                        setState(() {
                          isOpen = !isOpen;
                        });
                      },
                      child: BaseContainer(
                        child: Padding(
                          padding: EdgeInsets.only(
                              top: 19.w, bottom: 18.w, left: 15.w),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  ProjectText(
                                    text: 'Помощь',
                                    fontSize: 18,
                                    fontWeight: FontWeight.w600,
                                  ),
                                  SizedBox(
                                    width: 218.w,
                                  ),
                                  SvgPicture.asset(
                                    ProjectIcons.arrowDown,
                                    width: 24.w,
                                    height: 24.w,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                  : BaseContainer(
                      child: Padding(
                      padding:
                          EdgeInsets.only(top: 19.w, bottom: 18.w, left: 15.w),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  isOpen = !isOpen;
                                });
                              },
                              child: Container(
                                color: Colors.white,
                                child: Row(
                                  children: [
                                    ProjectText(
                                      text: 'Помощь',
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                    ),
                                    SizedBox(
                                      width: 218.w,
                                    ),
                                    SvgPicture.asset(
                                      ProjectIcons.arrowUp,
                                      width: 24.w,
                                      height: 24.w,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(
                              height: 10.w,
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(top: 5.w),
                                  child: Container(
                                    width: 60.w,
                                    height: 60.w,
                                    decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(100),
                                        image: DecorationImage(
                                            alignment: Alignment.topCenter,
                                            fit: BoxFit.cover,
                                            image: MemoryImage(base64Decode(
                                                widget.person.curatorEdu!
                                                    .photo!)))),
                                  ),
                                ),
                                SizedBox(
                                  width: 10.w,
                                ),
                                helpInfoCurators('По учебным вопросам:',
                                    widget.person.curatorEdu!),
                              ],
                            ),
                            SizedBox(
                              height: 20.w,
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: EdgeInsets.only(top: 5.w),
                                  child: Container(
                                    width: 60.w,
                                    height: 60.w,
                                    decoration: BoxDecoration(
                                        borderRadius:
                                            BorderRadius.circular(100),
                                        image: DecorationImage(
                                          alignment: Alignment.topCenter,
                                          fit: BoxFit.cover,
                                          image: NetworkImage(
                                              widget.person.curatorPay!.photo!),
                                        )),
                                  ),
                                ),
                                SizedBox(
                                  width: 10.w,
                                ),
                                helpInfoCurators(
                                    'По общим и финансовым вопросам: ',
                                    widget.person.curatorPay!),
                              ],
                            ),
                            SizedBox(
                              height: 30.w,
                            ),
                            ProjectText(
                              text: 'Техническая поддержка',
                              fontWeight: FontWeight.w600,
                              fontSize: 14.w,
                            ),
                            SizedBox(
                              height: 5.w,
                            ),
                            Row(
                              children: [
                                SvgPicture.asset(
                                  ProjectIcons.email,
                                  width: 14.w,
                                  height: 14.w,
                                ),
                                SizedBox(
                                  width: 7.w,
                                ),
                                GestureDetector(
                                    onTap: () {
                                      _launchInBrowser(
                                          'mailto:${widget.person.supportEmail}');
                                    },
                                    child: ProjectText(
                                      text: '${widget.person.supportEmail}',
                                      color: ProjectColors.blue,
                                      fontSize: 14.w,
                                    )),
                              ],
                            ),
                            SizedBox(
                              height: 5.w,
                            ),
                            Row(
                              children: [
                                SvgPicture.asset(
                                  ProjectIcons.phone,
                                  width: 14.w,
                                  height: 14.w,
                                ),
                                SizedBox(
                                  width: 7.w,
                                ),
                                GestureDetector(
                                    onTap: () {
                                      _launchInBrowser(
                                          'tel://${widget.person.supportPhone}');
                                    },
                                    child: ProjectText(
                                      text: '${widget.person.supportPhone}',
                                      color: ProjectColors.blue,
                                      fontSize: 14.w,
                                    )),
                              ],
                            ),
                            SizedBox(
                              height: 30.w,
                            ),
                            ProjectText(
                              text: 'Гид студента',
                              fontWeight: FontWeight.w600,
                              fontSize: 14.w,
                            ),
                            SizedBox(
                              height: 5.w,
                            ),
                            GestureDetector(
                              onTap: () {
                                _launchInBrowser(widget.person.studentGuide);
                              },
                              child: ProjectText(
                                text: 'Перейти',
                                color: ProjectColors.blue,
                                fontSize: 14.w,
                              ),
                            ),
                            SizedBox(
                              height: 25.w,
                            ),
                          ]),
                    )),
              SizedBox(height: 20.w),
              PrimaryButton(
                  isSmall: false,
                  onPressed: () {
                    // AppMetrica.reportEvent('Подача заявления');
                    setState(() {
                      _launched = _launchInBrowser(widget.person.document);
                    });
                  },
                  text: 'Подать заявление'),
              SizedBox(height: 10.w),
              SecondaryButton(
                  isSmall: false,
                  onPressed: () {
                    Get.dialog(Center(
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: ProjectColors.white,
                        ),
                        width: 345.w,
                        height: 180.w,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(height: 20.w),
                            Flexible(
                              fit: FlexFit.loose,
                              child: Padding(
                                padding:
                                    EdgeInsets.only(left: 26.w, right: 27.w),
                                child: ProjectText(
                                  text: 'Вы точно хотите выйти из профиля?',
                                  textALign: TextAlign.center,
                                  fontSize: 18,
                                ),
                              ),
                            ),
                            SizedBox(height: 35.w),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 22.w),
                              child: Row(
                                children: [
                                  GestureDetector(
                                    behavior: HitTestBehavior.translucent,
                                    onTap: () async {
                                      // AppMetrica.reportEvent(
                                      //     'Выход из профиля');
                                      // eticon_api 2.x
                                      await Api.post('logout',
                                          body: {},
                                          testMode: true,
                                          isAuth: true);
                                      Api.setToken('');
                                      cleanCash();
                                      DisciplineHistoryST.instance
                                          .clearHistory();
                                      CubitST.instance.clearCubits();
                                      Get.offAll(
                                          () => const AuthScreenProvider(),
                                          transition: tr.Transition.cupertino);
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: ProjectColors.blue,
                                        borderRadius:
                                            BorderRadius.circular(6.w),
                                      ),
                                      width: 140.w,
                                      height: 55.w,
                                      child: Center(
                                        child: ProjectText(
                                          text: 'Да',
                                          fontSize: 18,
                                          fontWeight: FontWeight.w600,
                                          color: ProjectColors.white,
                                        ),
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 21.w,
                                  ),
                                  GestureDetector(
                                    behavior: HitTestBehavior.translucent,
                                    onTap: () {
                                      Get.back();
                                    },
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: Colors.transparent,
                                        border: Border.all(
                                            color: ProjectColors.blue,
                                            width: 1.w),
                                        borderRadius:
                                            BorderRadius.circular(6.w),
                                      ),
                                      width: 140.w,
                                      height: 55.w,
                                      child: Center(
                                        child: ProjectText(
                                          text: 'Нет',
                                          fontSize: 18,
                                          fontWeight: FontWeight.w600,
                                          color: ProjectColors.blue,
                                        ),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    ));
                  },
                  text: 'Выйти из профиля'),
              SizedBox(height: 20.w),
              TextButton(
                onPressed: () {
                  Get.dialog(Center(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: ProjectColors.white,
                      ),
                      width: 345.w,
                      height: 180.w,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 20.w),
                          Flexible(
                            fit: FlexFit.loose,
                            child: Padding(
                              padding: EdgeInsets.only(left: 26.w, right: 27.w),
                              child: ProjectText(
                                text:
                                    'Внимание, удаление профиля не позволит пользоваться приложением, продолжить ?',
                                textALign: TextAlign.center,
                                fontSize: 18,
                              ),
                            ),
                          ),
                          SizedBox(height: 20.w),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 22.w),
                            child: Row(
                              children: [
                                GestureDetector(
                                  behavior: HitTestBehavior.translucent,
                                  onTap: () async {
                                    // eticon_api 2.x
                                    await Api.post('delete-account',
                                        body: {}, testMode: true, isAuth: true);
                                    Api.setToken('');
                                    cleanCash();
                                    DisciplineHistoryST.instance.clearHistory();
                                    CubitST.instance.clearCubits();
                                    Get.offAll(() => const AuthScreenProvider(),
                                        transition: tr.Transition.cupertino);
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: ProjectColors.blue,
                                      borderRadius: BorderRadius.circular(6.w),
                                    ),
                                    width: 140.w,
                                    height: 55.w,
                                    child: Center(
                                      child: ProjectText(
                                        text: 'Да',
                                        fontSize: 18,
                                        fontWeight: FontWeight.w600,
                                        color: ProjectColors.white,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: 21.w,
                                ),
                                GestureDetector(
                                  behavior: HitTestBehavior.translucent,
                                  onTap: () {
                                    Get.back();
                                  },
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Colors.transparent,
                                      border: Border.all(
                                          color: ProjectColors.blue,
                                          width: 1.w),
                                      borderRadius: BorderRadius.circular(6.w),
                                    ),
                                    width: 140.w,
                                    height: 55.w,
                                    child: Center(
                                      child: ProjectText(
                                        text: 'Нет',
                                        fontSize: 18,
                                        fontWeight: FontWeight.w600,
                                        color: ProjectColors.blue,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ));
                },
                child: ProjectText(
                  text: 'Удалить профиль',
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: ProjectColors.blue,
                ),
              ),
              SizedBox(height: 35.w),
            ],
          ),
        ),
      ),
    );
  }

  Widget contactsWidget(String text, String icon, bool isSocial) {
    if (isSocial == false) {
      return Row(
        children: [
          Padding(
            padding: EdgeInsets.only(left: 1.17.w, top: 2.14.w),
            child: SvgPicture.asset(
              icon,
              color: ProjectColors.iconHelp,
              width: 11.67.w,
              height: 11.67.w,
            ),
          ),
          SizedBox(
            width: 8.17.w,
          ),
          ProjectText(
            text: '${text}',
            color: ProjectColors.blue,
            fontSize: 11,
          ),
        ],
      );
    } else {
      return GestureDetector(
        onTap: () {
          Clipboard.setData(ClipboardData(text: text));
          Get.rawSnackbar(
              messageText: ProjectText(
                text: "Текст скопирован",
                fontSize: 14,
                fontWeight: FontWeight.w500,
                color: ProjectColors.background,
              ),
              borderRadius: 15,
              barBlur: 7,
              duration: const Duration(seconds: 3),
              backgroundColor:
                  Colors.grey.withValues(alpha: 0.8), // Исправлен withOpacity
              snackPosition: SnackPosition.TOP,
              margin: const EdgeInsets.all(10));
        },
        child: Row(
          children: [
            Padding(
              padding: EdgeInsets.only(left: 1.17.w, top: 2.14.w),
              child: SvgPicture.asset(
                ProjectIcons.whatsApp,
                color: ProjectColors.iconHelp,
                width: 11.67.w,
                height: 11.67.w,
              ),
            ),
            SizedBox(
              width: 5.w,
            ),
            Padding(
              padding: EdgeInsets.only(top: 2.14.w),
              child: SvgPicture.asset(
                ProjectIcons.telegram,
                color: ProjectColors.iconHelp,
                width: 11.67.w,
                height: 11.67.w,
              ),
            ),
            SizedBox(
              width: 5.w,
            ),
            Padding(
              padding: EdgeInsets.only(top: 2.14.w),
              child: SvgPicture.asset(
                ProjectIcons.viber,
                color: ProjectColors.iconHelp,
                width: 11.67.w,
                height: 11.67.w,
              ),
            ),
            SizedBox(
              width: 8.17.w,
            ),
            ProjectText(
              text: '${text}',
              color: ProjectColors.blue,
              fontSize: 11,
            ),
          ],
        ),
      );
    }
  }

  Widget helpInfoCurators(String text, CuratorModel curatorModel) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ProjectText(
          text: text,
          color: ProjectColors.helpText,
          fontSize: 11.w,
        ),
        SizedBox(
          height: 5.w,
        ),
        ProjectText(
          text:
              '${curatorModel.lastName}\n${curatorModel.firstName} ${curatorModel.secondName}',
          fontWeight: FontWeight.w600,
          fontSize: 14.w,
        ),
        SizedBox(
          height: 6.w,
        ),
        ProjectText(
          text: 'Контакты',
          color: ProjectColors.helpText,
          fontSize: 11.w,
        ),
        SizedBox(height: 4.w),
        GestureDetector(
            onTap: () {
              _launchInBrowser('mailto:${curatorModel.email}');
            },
            child: contactsWidget(
                '${curatorModel.email}', ProjectIcons.email, false)),
        SizedBox(
          height: 5.w,
        ),
        GestureDetector(
            onTap: () {
              _launchInBrowser(
                  'tel:${curatorModel.phoneHot!.replaceAll(' ', '')}');
            },
            child: contactsWidget(
                "${curatorModel.phoneHot!} вн. ${curatorModel.phoneInternal}",
                ProjectIcons.phone,
                false)),
        SizedBox(
          height: 5.w,
        ),
        GestureDetector(
            onTap: () {
              _launchInBrowser(
                  'tel:${curatorModel.phone!.replaceAll(' ', '')}');
            },
            child: contactsWidget(
                '${curatorModel.phone}', ProjectIcons.phone, false)),
        SizedBox(
          height: 4.w,
        ),
        curatorModel.skype != null && curatorModel.skype != ''
            ? GestureDetector(
                onTap: () {
                  // url_launcher: launch заменен на launchUrl
                  launchUrl(Uri.parse(
                      'skype://' + curatorModel.skype!.replaceAll(' ', '')));
                },
                child: contactsWidget(
                    '${curatorModel.skype}', ProjectIcons.skype, false))
            : SizedBox(),
        SizedBox(
          height: 4.w,
        ),
        curatorModel.social != null && curatorModel.social != ''
            ? contactsWidget(
                '${curatorModel.social}', ProjectIcons.whatsApp, true)
            : SizedBox(),
      ],
    );
  }

  Future<void> _launchInBrowser(String? url) async {
    if (url == null) return;
    final Uri url_link = Uri.parse(url);
    if (await canLaunchUrl(url_link)) {
      await launchUrl(url_link,
          mode: LaunchMode.platformDefault, webOnlyWindowName: "site");
    } else {
      throw 'Could not launch $url';
    }
  }

  Widget personalDataText(String? text, double size, Color color) {
    if (text == 'null' || text == null) {
      text = '-';
    }
    return ProjectText(
      text: text,
      fontSize: size,
      color: color,
    );
  }

  Widget headAndDescriptionText(String? mainText, String? descripText) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 5.w),
        personalDataText(mainText, 11, ProjectColors.helpText),
        SizedBox(height: 3.w),
        personalDataText(descripText, 12, ProjectColors.descBlack),
      ],
    );
  }

  void cleanCash() {
    GetStorage().remove(ProjectConsts.DASHBOARD_JSON);
    GetStorage().remove(ProjectConsts.EDUCATION_JSON);
    GetStorage().remove(ProjectConsts.PAYMENT_JSON);
    GetStorage().remove(ProjectConsts.EVENT_JSON);
  }
}
