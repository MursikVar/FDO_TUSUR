import 'package:tusur_fdo/models/current_progress_model.dart';

class AllTimeProgressModel {
  int? progress;
  List<CurrentProgressModel?>? semesters;

  AllTimeProgressModel({this.progress, this.semesters});

  AllTimeProgressModel.fromJson(Map<String, dynamic> json) {
    progress = json['progress'].toInt();
    if (json['semesters'] != null) {
      semesters = [];
      json['semesters'].forEach((v) {
        semesters!.add(CurrentProgressModel.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['progress'] = this.progress;
    if (this.semesters != null) {
      data['semesters'] = this.semesters!.map((v) => v!.toJson()).toList();
    }
    return data;
  }
}

