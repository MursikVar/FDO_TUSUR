import 'package:eticon_api/eticon_api.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tusur_fdo/screens/recovery_screen/cubit/recovery_screen_state.dart';

class RecoveryScreenCubit extends Cubit<RecoveryScreenState> {
  RecoveryScreenCubit() : super(RecoveryInitScreenState());

  Future<void> recovery({required String login, required String email}) async {
    try {
      emit(RecoveryLoadingScreenState());
      Map<String, dynamic> response = await Api.post(
          'reset_password',
          body: {'login': login, 'email': email},
          testMode: true); //@todo: Вставить FCM
      emit(RecoverySuccessScreenState());
    } on APIException catch (error) {
      if (error.code == 404 && error.body
          .toString()
          .isNotEmpty) {
        emit(RecoveryPassErrorScreenState());
      }else {
        emit(RecoveryErrorScreenState());
      }
    }
  }
}