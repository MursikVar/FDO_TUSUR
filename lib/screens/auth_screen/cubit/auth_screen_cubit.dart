import 'dart:io';

import 'package:eticon_api/eticon_api.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tusur_fdo/screens/auth_screen/cubit/auth_cubit_state.dart';

class AuthScreenCubit extends Cubit<AuthScreenState> {
  AuthScreenCubit() : super(AuthInitScreenState());

  Future<void> login({required String login, required String password}) async {
    try {
      if (isClosed) return;
      emit(AuthLoadingScreenState());

      // Просто получаем токен. Это не зависнет.
      String? token = await FirebaseMessaging.instance.getToken();

      Map<String, dynamic> response = await Api.post(
        'login',
        body: {'login': login, 'password': password, 'fcm_id': token ?? ''},
      );
      Api.setToken(response['token']);

      if (isClosed) return;
      emit(AuthSuccessLoginScreenState());
    } on APIException catch (error) {
      if (isClosed) return;
      print(error.body);
      if (error.code == 404 && error.body.toString().isNotEmpty) {
        emit(AuthErrorLoginScreenState());
      } else {
        emit(AuthErrorScreenState());
      }
    } catch (e) {
      if (isClosed) return;
      print('Ошибка Firebase или сети: $e');
      emit(AuthErrorScreenState());
    }
  }
}

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}
