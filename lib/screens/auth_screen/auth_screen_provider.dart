import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tusur_fdo/screens/auth_screen/auth_screen.dart';
import 'package:tusur_fdo/screens/auth_screen/cubit/auth_screen_cubit.dart';

class AuthScreenProvider extends StatelessWidget {
  // final String? regLink;
  const AuthScreenProvider({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider<AuthScreenCubit>(
      create: (context) => AuthScreenCubit(),
      child: AuthScreen(),
    );
  }
}
