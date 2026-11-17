import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:get/get_navigation/src/snackbar/snackbar.dart';
import 'package:tusur_fdo/global_utils/project_colors.dart';
import 'package:tusur_fdo/global_utils/project_icons.dart';
import 'package:tusur_fdo/global_widgets/project_text.dart';
import 'package:tusur_fdo/models/curator_model.dart';
import 'package:tusur_fdo/models/messenger_model.dart';
import 'package:url_launcher/url_launcher.dart';
import 'base_container.dart';
import 'package:flutter/services.dart';

class HelperWidget extends StatefulWidget {
  final CuratorModel curator;
  final bool isPayment;
  final String title;

  HelperWidget(
      {required this.curator, required this.title, this.isPayment = false});

  @override
  State<HelperWidget> createState() => _HelperWidgetState();
}

class _HelperWidgetState extends State<HelperWidget> {
  late bool isShow;

  @override
  void initState() {
    isShow = true;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final context = SecurityContext.defaultContext;
    context.allowLegacyUnsafeRenegotiation = true;
    return GestureDetector(
      onTap: () {
        // setState(() {
        //   isShow = !isShow;
        // });
      },
      child: BaseContainer(
        color: ProjectColors.yellow,
        child: Padding(
          padding: EdgeInsets.all(10.w),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (widget.curator.photo != null) ...[
                Padding(
                  padding: EdgeInsets.only(top: 5.w, right: 10.w),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(100),
                    child: Container(
                      width: 60.w,
                      height: 60.w,
                      decoration: !widget.isPayment
                          ? BoxDecoration(
                              image: DecorationImage(
                                  alignment: Alignment.topCenter,
                                  fit: BoxFit.cover,
                                  image: MemoryImage(
                                      base64Decode(widget.curator.photo!))))
                          : BoxDecoration(
                              image: DecorationImage(
                                  alignment: Alignment.topCenter,
                                  fit: BoxFit.cover,
                                  image: NetworkImage(widget.curator.photo!))),
                      // child: !widget.isPayment
                      //     ? Image.memory(
                      //         base64Decode(widget.curator.photo!),
                      //         fit: BoxFit.fitWidth,
                      //       )
                      //     : Image.network(
                      //         widget.curator.photo!,
                      //         fit: BoxFit.fitWidth,
                      //         errorBuilder: (context, obj, stack) {
                      //           return Image.asset(
                      //             ProjectIcons.avatar,
                      //             fit: BoxFit.fitWidth,
                      //           );
                      //         },
                      //       ),
                      // child: Image.network('https://st3.depositphotos.com/1003989/i/600/depositphotos_177068250-stock-photo-bad-teacher-woman-holding-wooden.jpg', fit: BoxFit.fitHeight,)),
                    ),
                  ),
                ),
              ],
              if (isShow)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    ProjectText(
                      text: widget.title,
                      color: ProjectColors.filthyYellow,
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                    ),
                    SizedBox(
                      height: 5.w,
                    ),
                    ProjectText(
                      text:
                          "${widget.curator.lastName}\n${widget.curator.firstName} ${widget.curator.secondName}",
                      color: ProjectColors.headerText,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                    SizedBox(
                      height: 5.w,
                    ),
                    GestureDetector(
                      behavior: HitTestBehavior.translucent,
                      onTap: () {
                        setState(() {
                          // print(widget.curator.secondName);
                          // print(widget.curator.firstName);
                          // print(widget.curator.phone);
                          // print(widget.curator.email);
                          // print(widget.curator.lastName);
                          // print(widget.curator.phoneHot);
                          // print(widget.curator.phoneInternal);
                          // print(widget.curator.photo);
                          // print(widget.curator.skype);
                          // print(widget.curator.social);
                          // for(dynamic fel in widget.curator.messengers!){
                          //   print(fel.toString());
                          //   print(fel.tlg);
                          //   print(fel.wa);
                          //   print(fel.vbr);
                          // }

                          isShow = false;
                        });
                      },
                      child: ProjectText(
                        text: "Показать контакты",
                        color: ProjectColors.blue,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    )
                  ],
                )
              else
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    ProjectText(
                      text: widget.title,
                      color: ProjectColors.filthyYellow,
                      fontSize: widget.title.contains('куратор') ? 11 : 10.5,
                      fontWeight: FontWeight.w500,
                    ),
                    SizedBox(
                      height: 5.w,
                    ),
                    ProjectText(
                      text:
                          "${widget.curator.lastName}\n${widget.curator.firstName} ${widget.curator.secondName}",
                      color: ProjectColors.headerText,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                    SizedBox(
                      height: 6.w,
                    ),
                    ProjectText(
                      text: "Контакты:",
                      color: ProjectColors.filthyYellow,
                      fontSize: 11,
                      fontWeight: FontWeight.w500,
                    ),
                    SizedBox(
                      height: 4.w,
                    ),
                    GestureDetector(
                      behavior: HitTestBehavior.translucent,
                      onTap: () {
                        final emailUrl = Uri.parse('mailto://' + widget.curator.email!);
                        launchUrl(emailUrl);
                      },
                      child: Row(
                        children: [
                          SvgPicture.asset(
                            ProjectIcons.email,
                            width: 14.w,
                            height: 14.w,
                            color: ProjectColors.filthyYellow,
                          ),
                          SizedBox(
                            width: 7.w,
                          ),
                          ProjectText(
                            text: widget.curator.email ?? '',
                            color: ProjectColors.blue,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          )
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 3.w,
                    ),
                    GestureDetector(
                      behavior: HitTestBehavior.translucent,
                      onTap: () {
                        final telUrl = Uri.parse('tel://' +
                            widget.curator.phoneHot!.replaceAll(' ', ''));
                        launchUrl(telUrl);
                      },
                      child: Row(
                        children: [
                          SvgPicture.asset(
                            ProjectIcons.phone,
                            width: 14.w,
                            height: 14.w,
                            color: ProjectColors.filthyYellow,
                          ),
                          SizedBox(
                            width: 7.w,
                          ),
                          ProjectText(
                            text:
                                "${widget.curator.phoneHot!.replaceAll(' ', '')} вн. ${widget.curator.phoneInternal}",
                            color: ProjectColors.blue,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      height: 3.w,
                    ),
                    GestureDetector(
                      behavior: HitTestBehavior.translucent,
                      onTap: () {
                        // launch('tel://' +
                        //     widget.curator.phone!.replaceAll(' ', ''));
                      },
                      child: Row(
                        children: [
                          SvgPicture.asset(
                            ProjectIcons.phone,
                            width: 14.w,
                            height: 14.w,
                            color: ProjectColors.filthyYellow,
                          ),
                          SizedBox(
                            width: 7.w,
                          ),
                          ProjectText(
                            text: widget.curator.phone!.replaceAll(' ', ''),
                            color: ProjectColors.blue,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          )
                        ],
                      ),
                    ),
                    if (!widget.curator.skype.isNullOrEmpty) ...[
                      SizedBox(
                        height: 5.w,
                      ),
                      GestureDetector(
                        onTap: (){
                          final skypeUrl = Uri.parse('skype://' +
                              widget.curator.skype!.replaceAll(' ', ''));
                          launchUrl(skypeUrl);
                        },
                        child: Row(
                          children: [
                            SvgPicture.asset(
                              ProjectIcons.skype,
                              width: 14.w,
                              height: 14.w,
                              color: ProjectColors.filthyYellow,
                            ),
                            SizedBox(
                              width: 7.w,
                            ),
                            ProjectText(
                              text: widget.curator.skype!,
                              color: ProjectColors.blue,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            )
                          ],
                        ),
                      ),
                    ],
                    if ((widget.curator.messengers?.isNotEmpty ?? false) && widget.curator.social.isNullOrEmpty) ...[
                      SizedBox(
                        height: 5.w,
                      ),
                      getIcons(widget.curator.messengers)
                    ] else if (!widget.curator.social.isNullOrEmpty) ...[
                      SizedBox(
                        height: 5.w,
                      ),
                      GestureDetector(
                        onTap: (){
                            Clipboard.setData(ClipboardData(text: widget.curator.social!));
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
                                backgroundColor: Colors.grey.withOpacity(0.8),
                                snackPosition: SnackPosition.TOP,
                                margin: const EdgeInsets.all(10));
                        },
                        child: Row(
                          children: [
                            SvgPicture.asset(
                              ProjectIcons.viber,
                              width: 14.w,
                              height: 14.w,
                              color: ProjectColors.filthyYellow,
                            ),
                            SizedBox(
                              width: 5.w,
                            ),
                            SvgPicture.asset(
                              ProjectIcons.telegram,
                              width: 14.w,
                              height: 14.w,
                              color: ProjectColors.filthyYellow,
                            ),
                            SizedBox(
                              width: 5.w,
                            ),
                            SvgPicture.asset(
                              ProjectIcons.whatsApp,
                              width: 13.w,
                              height: 13.w,
                              color: ProjectColors.filthyYellow,
                            ),
                            SizedBox(
                              width: 7.w,
                            ),
                            ProjectText(
                              text: widget.curator.social!.replaceAll(' ', ''),
                              color: ProjectColors.blue,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            )
                          ],
                        ),
                      ),
                    ],
                    SizedBox(
                      height: 8.w,
                    ),
                    GestureDetector(
                      behavior: HitTestBehavior.translucent,
                      onTap: () {
                        setState(() {
                          isShow = true;
                        });
                      },
                      child: ProjectText(
                        text: "Свернуть",
                        color: ProjectColors.blue,
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    )
                  ],
                )
            ],
          ),
        ),
      ),
    );
  }

  Widget getIcons(List<MessengerModel>? messengers) {
    List<Widget>? icons = [];
    String? phone = '';
    for (int i = 0; i < messengers!.length; i++) {
      if (messengers[i].wa.isNullOrEmpty) {
        icons.add(
          SvgPicture.asset(
            ProjectIcons.whatsApp,
            width: 13.w,
            height: 13.w,
            color: ProjectColors.filthyYellow,
          ),
        );
      }
      if (messengers[i].tlg.isNullOrEmpty) {
        icons.add(
          SvgPicture.asset(
            ProjectIcons.telegram,
            width: 13.w,
            height: 13.w,
            color: ProjectColors.filthyYellow,
          ),
        );
      }
      if (messengers[i].vbr.isNullOrEmpty) {
        icons.add(
          SvgPicture.asset(
            ProjectIcons.viber,
            width: 13.w,
            height: 13.w,
            color: ProjectColors.filthyYellow,
          ),
        );
      }
    }
    if(!messengers[0].wa!.isNullOrEmpty){
      phone = messengers[0].wa!;
    }else if(!messengers[0].tlg!.isNullOrEmpty){
      phone = messengers[0].tlg!;
    }else if(!messengers[0].vbr!.isNullOrEmpty){
      phone = messengers[0].vbr!;
    }
    icons.add(SizedBox(width: 7.w,));
    icons.add(ProjectText(
      text: phone,
      color: ProjectColors.blue,
      fontSize: 11,
      fontWeight: FontWeight.w600,
    ));

    return GestureDetector(child: Row(children: icons), onTap: (){
      Clipboard.setData(ClipboardData(text: widget.curator.social!));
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
          backgroundColor: Colors.grey.withOpacity(0.8),
          snackPosition: SnackPosition.TOP,
          margin: const EdgeInsets.all(10));
    },);
  }
}

extension StringExtension on String? {
  bool get isNullOrEmpty => this == null || this!.isEmpty;
}
