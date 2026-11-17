import 'dart:developer';

import 'package:eticon_api/eticon_api.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:tusur_fdo/global_utils/project_file_picker.dart';
import 'package:tusur_fdo/models/profile_model.dart';
import 'package:tusur_fdo/screens/profile_screen/cubit/profile_screen_state.dart';

class ProfileScreenCubit extends Cubit<ProfileScreenState>{

  ProfileScreenCubit() : super(ProfileScreenInitState());
  Future<void> getData(Map<String, dynamic> body) async {
    emit(ProfileScreenLoadingState());
    try {
      log(body.toString());
      Map<String, dynamic> response = await Api.post('upload_file', isAuth: true, body: body, testMode: true);
      String photo = response['key'];
      log(response['key'], name: 'response');
      emit(ProfileScreenLoadedState(photo: photo));
      log(photo, name: 'photo');
    } on APIException catch (error) {
      if(error.code == 0) {
        emit(ProfileScreenErrorState(errMessage: 'No internet connection...'));
      }
      else {
        emit(ProfileScreenErrorState(errMessage: 'Ups...'));
      }
    }
  }
  }