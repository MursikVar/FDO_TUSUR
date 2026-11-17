import 'package:tusur_fdo/models/all_time_progress_model.dart';
import 'package:tusur_fdo/models/current_progress_model.dart';

abstract class BottomSheetWidgetState {}

class EventBottomSheetWidgetState extends BottomSheetWidgetState {}

class PredmetsBottomSheetWidgetState extends BottomSheetWidgetState {
  //Вернутся к событиям или нет
  late bool toEvent;

  //Список предметов
  late CurrentProgressModel predmetsList;

  //Закрыть ли боттом щит
  late bool closed;

  //Список семестров
  late AllTimeProgressModel semesters;

  //Номер семетсра
  late int sem;

  PredmetsBottomSheetWidgetState(
      {required this.toEvent,
      required this.predmetsList,
      required this.closed,
      required this.semesters,
      required this.sem});
}

class SemestrBottomSheetWidgetState extends BottomSheetWidgetState {
  late AllTimeProgressModel semestersList;
  late bool closed;

  SemestrBottomSheetWidgetState(
      {required this.semestersList, required this.closed});
}
