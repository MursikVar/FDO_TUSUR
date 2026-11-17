class SemestersFromDashModel {
  String? semester;
  int? progress;

  SemestersFromDashModel({this.semester, this.progress});

  SemestersFromDashModel.fromJson(Map<String, dynamic> json) {
    semester = json['semester'];
    progress = json['progress'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['semester'] = this.semester;
    data['progress'] = this.progress;
    return data;
  }
}