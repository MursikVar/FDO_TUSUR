import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';
import 'package:tusur_fdo/global_utils/project_const.dart';
import 'package:tusur_fdo/global_widgets/project_appbar.dart';
import 'package:tusur_fdo/global_widgets/tab_bar/project_tab.dart';
import 'package:tusur_fdo/global_widgets/tab_bar/project_tab_bar.dart';
import 'package:tusur_fdo/screens/education_screen/cubit/education_screen_state.dart';
import 'package:tusur_fdo/screens/education_screen/widgets/semester_tab.dart';

class EducationScreenBody extends StatefulWidget {
  late EducationLoadedScreenState state;
  late int initialIndex;

  EducationScreenBody({required this.state, required this.initialIndex});

  @override
  _EducationScreenBodyState createState() => _EducationScreenBodyState();
}

class _EducationScreenBodyState extends State<EducationScreenBody>
    with TickerProviderStateMixin {
  late int ctrlIndex;
  late TabController controller;

  @override
  void initState() {
   ctrlIndex =
        widget.initialIndex == -1 ? widget.state.curIndex : widget.initialIndex;

    GetStorage().listenKey(ProjectConsts.EDUCATION_LISTNER, (value) {
      if (mounted) {
        setState(() {
          ctrlIndex = widget.state.curIndex;
          controller.index = ctrlIndex;
        });
      }
    });
    controller = getTabController();
   if(GetStorage().read(ProjectConsts.TAB_VIEW_INDEX) == null){
     GetStorage().write(ProjectConsts.TAB_VIEW_INDEX,   controller.index);
   }
    controller.addListener(() {
      setState(() {
        ctrlIndex = controller.index;

      });
      GetStorage().write(ProjectConsts.TAB_VIEW_INDEX, controller.index);
    });

    super.initState();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: ProjectAppbar(
        title: "Учебный план",
        isLeading: false,
        tabBar: ProjectTabBar(
          controller: controller,
          tabs: generTab(),
        ),
      ), body: TabBarView(
        controller: controller,
        children: getSemestsTab(),
      ),
    );
  }

  List<ProjectTab> generTab() {
    return List.generate(
        widget.state.semesters.length,
        // Таб проекта в  него уже заложена логика перекрашивания
        (index) => ProjectTab(
              index: index,
              curSem: widget.state.curIndex,
              ctrlIndex: ctrlIndex,
              ///Вообще не трогаем эти 3 параметра
              text: widget.state.semesters[index].name!,
              right: index == widget.state.semesters.length - 1 ? 15 : 10,
              left: index == 0 ? 15 : 10,
            ));
  }

  List<SemesterTab> getSemestsTab() {
    List<SemesterTab> semesters =  List.generate(
        widget.state.semesters.length,
            (index) => SemesterTab(
          questionLink: widget.state.questionLink,
          semester: widget.state.semesters[index],
          curator: widget.state.curator,
              consaltingLink: widget.state.consaltingLink,
        ));
     return semesters;
  }

  TabController getTabController() {
    return TabController(
        length: widget.state.semesters.length,
        vsync: this,
        initialIndex: ctrlIndex);
  }
}
