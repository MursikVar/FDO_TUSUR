class ConsultationModel {
  String? phone;
  String? question;
  List<Files>? files;

  ConsultationModel({this.phone, this.question, this.files});

  ConsultationModel.fromJson(Map<String, dynamic> json) {
    phone = json['phone'];
    question = json['question'];
    if (json['files'] != null) {
      files = [];
      json['files'].forEach((v) {
        files!.add(Files.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['phone'] = phone;
    data['question'] = question;
    if (files != null) {
      data['files'] = files!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Files {
  String? format;
  String? base;

  Files({this.format, this.base});

  Files.fromJson(Map<String, dynamic> json) {
    format = json['format'];
    base = json['base'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['format'] = format;
    data['base'] = base;
    return data;
  }
}