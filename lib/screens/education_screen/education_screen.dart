import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:tusur_fdo/global_utils/project_colors.dart';
import 'package:tusur_fdo/global_widgets/error_screen.dart';
import 'package:tusur_fdo/global_widgets/project_appbar.dart';
import 'package:tusur_fdo/global_widgets/project_text.dart';
import 'package:tusur_fdo/screens/education_screen/cubit/education_screen_state.dart';
import 'package:tusur_fdo/screens/education_screen/widgets/education_screen_body.dart';

import 'cubit/education_screen_cubit.dart';

class EducationScreen extends StatefulWidget {
  // Убрали late, сделали final (виджет должен быть неизменяемым)
  final int initialIndex;

  const EducationScreen({super.key, required this.initialIndex});

  @override
  _EducationScreenState createState() => _EducationScreenState();
}

class _EducationScreenState extends State<EducationScreen>
    with TickerProviderStateMixin {
  
  @override
  void initState() {
    super.initState();
    log("Произошел инит стейт");
    
    // Вызываем загрузку данных ОДИН РАЗ при старте экрана
    // Делаем это через микротаску, чтобы контекст успел инициализироваться
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<EducationScreenCubit>().getPlans();
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<EducationScreenCubit, EducationScreenState>(
      builder: (context, state) {
        if (state is EducationLoadingScreenState) {
          // УБРАЛИ getPlans() отсюда!
          return Scaffold(
            appBar: ProjectAppbar(
              title: "Учебный план",
              isLeading: false,
            ),
            body: const Center(
              child: CupertinoActivityIndicator(),
            ),
          );
        }
        if (state is EducationEmptyScreenState) {
          return Scaffold(
            appBar: ProjectAppbar(
              title: "Учебный план",
              isLeading: false,
            ),
            body: Center(
              child: ProjectText(
                text: "Данных нет",
                color: ProjectColors.black,
                fontWeight: FontWeight.w800,
                fontSize: 14,
              ),
            ),
          );
        }
        if (state is EducationErrorScreenState) {
          return Scaffold(
            appBar: ProjectAppbar(
              title: "Учебный план",
              isLeading: false,
            ),
            body: ErrorScreen(
              onPressed: () {
                context.read<EducationScreenCubit>().emit(EducationLoadingScreenState());
              },
            ),
          );
        }

        if (state is EducationLoadedScreenState) {
          // Защита от краша TabController
          int safeIndex = widget.initialIndex < 0 ? 0 : widget.initialIndex;

          return EducationScreenBody(state: state, initialIndex: safeIndex);
        }
        return Container();
      },
      listener: (context, state) {
        if (state is EducationLoadedScreenState) {
          // Оставляем твой setState, он нужен для обновления index
          setState(() {});
        }
      },
    );
  }
}