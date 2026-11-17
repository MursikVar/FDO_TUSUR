class CurrentProgressModel {
  //Прогресс по текущему семестру
  int? semester;
  int? progress;
  //Где нет долгов по текущему семестру
  List<String?>? disciplineAgree;
  // Где есть долги по текущему
  List<String?>? disciplineDegree;

  CurrentProgressModel({this.progress, this.disciplineAgree, this.disciplineDegree, this.semester});

  CurrentProgressModel.fromJson(Map<String, dynamic> json) {
    semester = json['semester'];
    progress = json['progress'].toInt();
    disciplineAgree = json['discipline_agree'].cast<String>();
    disciplineDegree = json['discipline_degree'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['progress'] = this.progress;
    data['discipline_agree'] = this.disciplineAgree;
    data['discipline_degree'] = this.disciplineDegree;
    data['semester'] = this.semester;
    return data;
  }
}