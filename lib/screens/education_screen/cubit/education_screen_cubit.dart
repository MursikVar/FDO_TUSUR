import 'dart:convert';
import 'dart:developer';

import 'package:eticon_api/eticon_api.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';
import 'package:tusur_fdo/global_utils/project_const.dart';
import 'package:tusur_fdo/models/curator_model.dart';
import 'package:tusur_fdo/models/semester_model.dart';
import 'package:tusur_fdo/screens/education_screen/cubit/education_screen_state.dart';

class EducationScreenCubit extends Cubit<EducationScreenState> {
  EducationScreenCubit() : super(EducationLoadingScreenState());

  List<SemesterModel> semesters = [];

  void switchChanged(bool val) {
    if (val) {
      getDutyScreen();
    } else {
      // getLoadedScreen();
    }
  }

  void getDutyScreen() {
    emit(EducationDutyScreenState());
  }

  // void getLoadedScreen(){
  //   emit(EducationLoadedScreenState(semesters: semesters));
  // }

  Future<void> getPlans() async {
    try {
      Map<String, dynamic> response =
          await Api.get('plans', isAuth: true, testMode: false);
      List<SemesterModel> l = [];
      log("Main1", name: "Check");
      for (Map<String, dynamic> elm in response['semester']) {
        l.add(SemesterModel.fromJson(elm));
      }
      log("Main", name: "Check");
      semesters = l;
      GetStorage().write(ProjectConsts.EDUCATION_JSON, jsonEncode(response));
      if(l.isEmpty || response['curator'] == null){
        log("1", name: "Check");
        emit(EducationEmptyScreenState());
        return;
      }
      emit(
        EducationLoadedScreenState(
          semesters: semesters,
          curator: CuratorModel.fromJson(response['curator']),
          questionLink: response['questionLink'],
          curIndex: response['currentSemester'],
          consaltingLink: response['consaltingLink']
        ),
      );
    } on APIException catch (error) {
      log("2", name: "Check");
      emit(EducationErrorScreenState());
      String? cash = GetStorage().read(ProjectConsts.EDUCATION_JSON);
      if (cash != null) {
        Map<String, dynamic> response = jsonDecode(cash);
        List<SemesterModel> l = [];
        for (Map<String, dynamic> elm in response['semester']) {
          l.add(SemesterModel.fromJson(elm));
        }
        semesters = l;
        if(l.isEmpty){
          emit(EducationEmptyScreenState());
          return;
        }
        emit(EducationLoadedScreenState(
          semesters: semesters,
          curator: response['curator'] == null
              ? null
              : CuratorModel.fromJson(response['curator']),
          questionLink: response['questionLink'],
          curIndex: response['currentSemester'],
          consaltingLink: response['consaltingLink']
        ));
      }
    } catch(e){
      log(e.toString(), name: 'ANOTHER');
    }
  }
}
