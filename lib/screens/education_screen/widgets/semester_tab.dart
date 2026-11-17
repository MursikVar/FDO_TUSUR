import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_switch/flutter_switch.dart';
import 'package:get_storage/get_storage.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:tusur_fdo/global_utils/project_colors.dart';
import 'package:tusur_fdo/global_widgets/helper_widget.dart';
import 'package:tusur_fdo/global_widgets/project_text.dart';
import 'package:tusur_fdo/models/curator_model.dart';
import 'package:tusur_fdo/models/semester_model.dart';
import 'package:tusur_fdo/screens/education_screen/cubit/education_screen_cubit.dart';
import 'package:tusur_fdo/screens/education_screen/widgets/discipline_container.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class SemesterTab extends StatefulWidget {
  final SemesterModel semester;
  final CuratorModel? curator;
  final Map<String, dynamic> questionLink;
  final Map<String, dynamic> consaltingLink;

  SemesterTab(
      {
      required this.semester,
      required this.curator,
      required this.questionLink,
        required this.consaltingLink
      });

  @override
  State<SemesterTab> createState() => _SemesterTabState();
}

class _SemesterTabState extends State<SemesterTab> {
  late bool _value;

  RefreshController _refreshController = RefreshController();

  void _onRefresh() async {
    BlocProvider.of<EducationScreenCubit>(context).getPlans();
  }

  @override
  void initState() {
    _value = GetStorage().read('duty') ?? false;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if (_refreshController.isRefresh) {
      _refreshController.refreshCompleted();
    }
    return SmartRefresher(
      controller: _refreshController,
      onRefresh: _onRefresh,
      header: CustomHeader(
        builder: (context, state) {
          return SizedBox(
              height: 55.w, child: Center(child: CupertinoActivityIndicator()));
        },
      ),
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Column(
            children: [
              SizedBox(
                height: 20.w,
              ),
              if (widget.curator != null) ...[
                HelperWidget(
                  curator: widget.curator!,
                  title: 'Ваш куратор по учебным вопросам:',
                ),
                SizedBox(
                  height: 17.w,
                ),
              ],
              GestureDetector(
                behavior: HitTestBehavior.translucent,
                onTap: (){
                  setState(() {
                    // GetStorage().write('duty', val);
                    setState(() {
                      _value = !_value;
                    });
                    // _value = val;
                    // BlocProvider.of<EducationScreenCubit>(context).switchChanged(val);
                  });
                },
                child: Padding(
                  padding: EdgeInsets.only(bottom: 15.5.w),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      ProjectText(
                        text: 'Показывать только долги',
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                      SizedBox(
                        width: 13.5.w,
                      ),
                      FlutterSwitch(
                        value: _value,
                        onToggle: (val) {
                          setState(() {
                            GetStorage().write('duty', val);
                            setState(() {
                              _value = val;
                            });
                             // _value = val;
                            // BlocProvider.of<EducationScreenCubit>(context).switchChanged(val);
                          });
                        },
                        height: 22.5.w,
                        width: 40.w,
                        activeColor: ProjectColors.blue,
                        inactiveColor: const Color.fromRGBO(229, 229, 229, 1),
                        padding: 4.w,
                        toggleSize: 16.w,
                      )
                    ],
                  ),
                ),
              ),
              Column(
                children: _getDisciplineContainer(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _getDisciplineContainer() {
    List<Widget> res = [];
    if (_value) {
      for (DisciplineModel elm in widget.semester.discipline!) {
        if (elm.duty != 3) {
          if (elm.duty == 1) {
            res.add(DisciplineContainer(
              discipline: elm,
              qLink: widget.questionLink,
              cLing: widget.consaltingLink,
            ));
          }
        }
      }
    } else {
      res = List.generate(
          widget.semester.discipline!.length,
          (index) => DisciplineContainer(
                discipline: widget.semester.discipline![index],
                qLink: widget.questionLink,
                cLing: widget.consaltingLink,
              ));
    }
    return res;
  }
}
