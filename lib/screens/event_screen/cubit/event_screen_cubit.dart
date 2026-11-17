import 'dart:convert';
import 'dart:developer';

import 'package:eticon_api/eticon_api.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';
import 'package:tusur_fdo/global_utils/project_const.dart';
import 'package:tusur_fdo/models/event_model.dart';
import 'package:tusur_fdo/screens/event_screen/cubit/event_screen_state.dart';

class EventScreenCubit extends Cubit<EventScreenState>{
  EventScreenCubit() : super(EventScreenLoadingState());

  Future<void> getData() async{
    try{
      Map<String, dynamic> response = await Api.get('news', isAuth: true, testMode: true);
      EventModel model = EventModel.fromJson(response);
      GetStorage().write(ProjectConsts.EVENT_JSON,  jsonEncode(response));
      log(response['newsLink'].toString(), name: 'NEWS');
      emit(EventScreenLoadedState(model: model, urlNews: response['newsLink'] ?? ''));

    } on APIException catch(error){
      String? cash = GetStorage().read(ProjectConsts.EVENT_JSON);
      if (cash != null){
        Map<String, dynamic> json = jsonDecode(cash);
        EventModel model = EventModel.fromJson(json);
        emit(EventScreenLoadedState(model: model, urlNews: ''));
      }
      else {
        emit(EventScreenErrorState());
      }
    }

  }

}

