import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tusur_fdo/global_utils/project_colors.dart';

class ProjectTabBar extends StatelessWidget implements PreferredSizeWidget {
  // 1. Добавили final, так как StatelessWidget требует неизменяемые поля
  final List<Widget> tabs;
  final TabController? controller; 

  // 2. Убрали late, поменяли двоеточие, добавили super.key (рекомендация Dart 3)
  const ProjectTabBar({super.key, required this.tabs, this.controller});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: TabBar(
        controller: controller,
        tabs: tabs,
        unselectedLabelColor: ProjectColors.tabsText,
        unselectedLabelStyle: TextStyle(
          fontSize: 16.w,
          fontWeight: FontWeight.w500,
        ),
        labelColor: ProjectColors.blue,
        labelStyle: TextStyle(
          fontSize: 16.w,
          fontWeight: FontWeight.w500,
        ),
        isScrollable: true,
        indicatorColor: Colors.transparent,
        labelPadding: const EdgeInsets.all(0), // добавили const
        // 3. Заменили MaterialStateProperty на WidgetStateProperty
        overlayColor: WidgetStateProperty.all(Colors.transparent), 
      ),
    );
  }

  @override
  Size get preferredSize => Size.fromHeight(30.w);
}