import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tusur_fdo/screens/consultant_screen/consultant_screen.dart';
import 'package:tusur_fdo/screens/consultant_screen/cubit/consultant_screen_cubit.dart';

class ConsultantScreenProvider extends StatelessWidget {
  const ConsultantScreenProvider({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ConsultantScreenCubit>(
      create: (context) => ConsultantScreenCubit(),
      child: const ConsultantScreen(),
    );
  }
}
