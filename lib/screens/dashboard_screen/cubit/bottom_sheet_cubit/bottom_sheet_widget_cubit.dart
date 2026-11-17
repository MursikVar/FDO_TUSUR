import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tusur_fdo/models/all_time_progress_model.dart';
import 'package:tusur_fdo/models/current_progress_model.dart';
import 'package:tusur_fdo/screens/dashboard_screen/cubit/bottom_sheet_cubit/bottom_sheet_widget_state.dart';

class BottomSheetWidgetCubit extends Cubit<BottomSheetWidgetState> {
  BottomSheetWidgetCubit() : super(EventBottomSheetWidgetState());

  Future<void> setEventState() async {
    emit(EventBottomSheetWidgetState());
  }

  Future<void> setPredmetsState({
    required bool toEvent,
    required CurrentProgressModel progressModel,
    bool closed = true,
    required AllTimeProgressModel semesters,
    required int sem,
  }) async {
    emit(PredmetsBottomSheetWidgetState(
        toEvent: toEvent,
        predmetsList: progressModel,
        closed: closed,
        semesters: semesters,
        sem: sem));
  }

  Future<void> setSemestState(
      AllTimeProgressModel semesters, bool closed) async {
    emit(SemestrBottomSheetWidgetState(
        semestersList: semesters, closed: closed));
  }

  Future<void> toEventOrToSemestrs({bool toEvent = true}) async {
    if (toEvent == true) {
      emit(EventBottomSheetWidgetState());
    } else {
      emit(EventBottomSheetWidgetState());
      // emit(SemestrBottomSheetWidgetState());
    }
  }
}
