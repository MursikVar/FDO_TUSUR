import 'dart:convert';
import 'dart:io';

import 'package:eticon_api/eticon_api.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tusur_fdo/models/consultation_model.dart';
import 'package:tusur_fdo/screens/consultant_screen/cubit/consultant_screen_state.dart';

class ConsultantScreenCubit extends Cubit<ConsultantScreenState> {
  ConsultantScreenCubit() : super(ConsultantInitScreenState());

  Future<void> send(
      {required String phone,
      required String question,
      required List<File> files}) async {
    try {
      emit(ConsultantLoadingScreenState());
      List<Files> filesToSend = [];
      for (File file in files) {
        print('!!uri - ${file.uri}');
        List<int> bytes = file.readAsBytesSync();
        filesToSend
            .add(Files(format: file.path.split('.').last, base: base64Encode(bytes)));
      }
      Map<String, dynamic> response = await Api.post(
          'consalting',
          isAuth: true,
          body: {"phone": phone, "question": question, "files": filesToSend}, testMode: true);
      emit(ConsultantSuccessLoginScreenState());
    } on APIException catch (error) {
      emit(ConsultantErrorScreenState());
    }
  }
}
