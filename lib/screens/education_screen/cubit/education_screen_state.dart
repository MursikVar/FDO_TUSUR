import 'package:tusur_fdo/models/curator_model.dart';
import 'package:tusur_fdo/models/semester_model.dart';

abstract class EducationScreenState {}

class EducationDutyScreenState extends EducationScreenState {}

class EducationLoadedScreenState extends EducationScreenState {
  final List<SemesterModel> semesters;
  final CuratorModel? curator;
  int curIndex;
  final Map<String, dynamic> questionLink;
  final Map<String, dynamic> consaltingLink;

  EducationLoadedScreenState(
      {required this.semesters,
      required this.curator,
      required this.questionLink,
      required this.curIndex,
      required this.consaltingLink});
}

class EducationErrorScreenState extends EducationScreenState {}

class EducationLoadingScreenState extends EducationScreenState {}

class EducationEmptyScreenState extends EducationScreenState {}
