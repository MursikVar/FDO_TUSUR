import 'dart:convert';
import 'dart:developer';

import 'package:eticon_api/eticon_api.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';
import 'package:tusur_fdo/global_utils/project_const.dart';
import 'package:tusur_fdo/global_utils/singletons/discipline_history_st.dart';
import 'package:tusur_fdo/global_utils/singletons/push_st.dart';
import 'package:tusur_fdo/models/dashboard_model.dart';
import 'package:tusur_fdo/screens/dashboard_screen/cubit/dashboard_screen_state.dart';

class DashboardScreenCubit extends Cubit<DashboarScreenState> {
  DashboardScreenCubit() : super(DashboardScreenLoadingState());

  Future<void> loading() async {
    String address = "profile";

    try {
      Map<String, dynamic> response =
          await Api.get(address, isAuth: true, testMode: true);

      if (isClosed) return; // <--- ДОБАВЛЕНО

      DashboardModel model = DashboardModel.fromJson(response);
      GetStorage().write(ProjectConsts.DASHBOARD_JSON, jsonEncode(response));
      model.statusScreen = getScreenStatus(model);
      PushST.instance.setPush(model.isPush!);
      log(model.profile!.supportEmail.toString(), name: "support email");
      log(model.profile!.supportPhone.toString(), name: "support phone");

      emit(DashboardScreenLoadedState(model: model));
    } on APIException catch (error) {
      if (isClosed) return; // <--- ДОБАВЛЕНО

      log(error.toString());
      if (error is APIException) {
        String? cash = GetStorage().read(ProjectConsts.DASHBOARD_JSON);
        if (cash != null) {
          log("Кэш обнаружен");
          Map<String, dynamic> json = jsonDecode(cash);
          DashboardModel model = DashboardModel.fromJson(json);
          model.statusScreen = getScreenStatus(model);
          PushST.instance.setPush(model.isPush!);

          if (isClosed) return; // <--- ДОБАВЛЕНО

          emit(DashboardScreenLoadedState(model: model));
          return;
        }
      }
      emit(DashboardScreenErrorState());
    }
  }

  bool getScreenStatus(DashboardModel model) {
    int len = DisciplineHistoryST.instance.history.length;
    bool statusScreen = true;
    if (model.payDuty == null &&
        model.eduDutyList == null &&
        model.event == null &&
        model.session == null &&
        model.notification == null) {
      statusScreen = false;
    }
    return statusScreen;
  }
}
