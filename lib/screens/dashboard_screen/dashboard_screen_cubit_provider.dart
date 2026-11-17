import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tusur_fdo/global_utils/nav_bar_cubit/nav_bar_cubit.dart';
import 'package:tusur_fdo/screens/dashboard_screen/cubit/bottom_sheet_cubit/bottom_sheet_widget_cubit.dart';
import 'package:tusur_fdo/screens/dashboard_screen/cubit/dashboard_screen_cubit.dart';
import 'package:tusur_fdo/screens/dashboard_screen/dashboard_screen.dart';

class DashboardScreenPrivoder extends StatefulWidget {
  const DashboardScreenPrivoder({Key? key}) : super(key: key);

  @override
  _DashboardScreenPrivoderState createState() =>
      _DashboardScreenPrivoderState();
}

class _DashboardScreenPrivoderState extends State<DashboardScreenPrivoder> {
  @override
  Widget build(BuildContext context) {

    return  DashboardScreen();

    // return BlocProvider(
    //   create: (context) => DashboardScreenCubit(),
    //   child: BlocProvider(
    //       create: (context) => BottomSheetWidgetCubit(),
    //       child: DashboardScreen()),
    // );
  }
}
