import 'package:eticon_api/eticon_api.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:tusur_fdo/global_utils/project_colors.dart';
import 'package:tusur_fdo/global_widgets/base_container.dart';
import 'package:tusur_fdo/global_widgets/project_text.dart';
import 'package:tusur_fdo/models/event_model.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tusur_fdo/screens/web_view_screen/web_view_screen.dart';
class NewsCard extends StatelessWidget {
  News model;
  String urlNews;

  NewsCard({required this.model, required this.urlNews});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.translucent,
      onTap: (){
        Get.to(WebViewScreen(title: "Новости",
          url: "${urlNews}id=${model.id}",
          isQR: false,), transition: Transition.cupertino );
      },
      child: Container(
        padding: EdgeInsets.only(left: 15.w, right: 15.w, top: 10.w),
        child: BaseContainer(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical:14.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ProjectText(text: model.title!, color: ProjectColors.mainText),
                SizedBox(height: 7.w,),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  mainAxisSize: MainAxisSize.max,
                  children: [
                    GestureDetector(
                        onTap: (){
                          // Get.to(WebViewScreen(title: "Новости",
                          //   url: "https://mobile.study.tusur.ru/webviews/news.php/?token=${Api.token}&id=${model.id}&c=news",
                          //   isQR: false,), transition: Transition.cupertino );
                          Get.to(WebViewScreen(title: "Новости",
                            url: "${urlNews}id=${model.id}",
                            isQR: false,), transition: Transition.cupertino );
                        },
                        child: ProjectText(text: "Подробнее..",
                        fontSize: 11, color: ProjectColors.helpText)),
                    ProjectText(text: model.date!, fontSize: 11, color: ProjectColors.helpText,),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
