import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:tusur_fdo/global_utils/project_colors.dart';
import 'package:tusur_fdo/global_utils/project_icons.dart';
import 'package:tusur_fdo/global_widgets/project_text.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProjectAppbar extends StatelessWidget implements PreferredSizeWidget {
  final bool isLeading;
  final String title;
  final PreferredSizeWidget? tabBar;

  ProjectAppbar({required this.title, this.isLeading = false, this.tabBar});

  @override
  Widget build(BuildContext context) {

    return AppBar(
      // brightness: Brightness.light,
      automaticallyImplyLeading: false,
      elevation: 0,
      titleSpacing: 0,
      bottom: this.tabBar,
      backgroundColor: ProjectColors.white,
      systemOverlayStyle: SystemUiOverlayStyle.dark,
      title: Row(
        children: [
          this.isLeading
              ? GestureDetector(
            onTap: () {
              Get.back();
            },
            behavior: HitTestBehavior.translucent,
            child: Row(
              children: [
                SizedBox(
                  width: 5.w,
                ),
                SvgPicture.asset(
                  ProjectIcons.arrowLeft,
                  height: 32.w,
                  width: 32.w,
                ),
              ],
            ),
          )
              : Container(),
          SizedBox(
            width: this.isLeading?  10.w : 15.w,
          ),
          ProjectText(
            text: this.title,
            color: ProjectColors.headerText,
            fontWeight: FontWeight.w700,
            fontSize: 24,
          ),
        ],
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(tabBar != null ? 90.w : 50.w);
}
