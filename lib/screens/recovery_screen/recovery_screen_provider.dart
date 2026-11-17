import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tusur_fdo/screens/recovery_screen/cubit/recovery_screen_cubit.dart';
import 'package:tusur_fdo/screens/recovery_screen/recovery_screen.dart';

class RecoveryScreenProvider extends StatelessWidget {
  const RecoveryScreenProvider({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider<RecoveryScreenCubit>(
      create: (context) => RecoveryScreenCubit(),
      child: RecoveryScreen(),
    );
  }
}
