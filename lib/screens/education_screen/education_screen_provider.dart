import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tusur_fdo/screens/education_screen/cubit/education_screen_cubit.dart';
import 'package:tusur_fdo/screens/education_screen/education_screen.dart';

class EducationScreenProvider extends StatelessWidget {
  late int tabBarIndex;
 EducationScreenProvider({required this.tabBarIndex});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<EducationScreenCubit>(
      create: (context) => EducationScreenCubit(),
      child: EducationScreen(initialIndex: tabBarIndex,),

    );
  }
}
