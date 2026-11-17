import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tusur_fdo/models/curator_model.dart';
import 'package:tusur_fdo/models/profile_model.dart';
import 'package:tusur_fdo/screens/profile_screen/profile_screen.dart';

import 'cubit/profile_screen_cubit.dart';

class ProfileScreenProvider extends StatelessWidget {
  ProfileModel person;
  ProfileScreenProvider({required this.person});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<ProfileScreenCubit>(
      create: (context) => ProfileScreenCubit(),
      child: ProfileScreen(person: person,),
    );
  }
}
