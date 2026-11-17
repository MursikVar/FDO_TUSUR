import 'dart:developer';

import 'package:get_storage/get_storage.dart';
import '../../../global_utils/project_const.dart';
import 'st_my_app.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:eticon_api/eticon_api.dart';

class CbMyApp extends Cubit<StMyApp> {
  CbMyApp() : super(StMyAppInit());
  
  Future<void> getData() async {
    String errorMessage = '';
    String regLink = '';
    bool isBlockApp = false;
  try {
    emit(StMyAppLoading());
      Map<String, dynamic> response =
      await Api.get('get-app-state', testMode: true);
      errorMessage = response['message'];
      isBlockApp = response['state'];
      regLink = response['register_link'];
      print(isBlockApp);
      GetStorage().write(ProjectConsts.REG_LINK, regLink);
      if (!isBlockApp) {
        emit(StMyAppCrash(erMessage: errorMessage));
      } else {
        emit(StMyAppLoaded());
      }
    } on APIException catch (e) {
    log(e.body.toString(), name: "ERROR API");
      emit(StMyAppError(error: e.code));
    }
  }
}
    