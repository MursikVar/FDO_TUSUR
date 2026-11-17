

class EduDutyListModel {
  String? name;
  int? semester;
  int? index;

  EduDutyListModel({this.name, this.semester, this.index});

  EduDutyListModel.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    semester = json['semester'];
    index = json['index'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    data['semester'] = this.semester;
    data['index'] = this.index;
    return data;
  }
}