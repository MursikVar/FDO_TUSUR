class SemesterModel {
  String? name;
  List<DisciplineModel>? discipline;

  SemesterModel({this.name, this.discipline});

  SemesterModel.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    if (json['discipline'] != null) {
      discipline = [];
      json['discipline'].forEach((v) {
        discipline!.add(DisciplineModel.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['name'] = name;
    if (discipline != null) {
      data['discipline'] = discipline!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class DisciplineModel {
  String? id;
  String? name;
  ///Codes:
  ///0 - Долг нету
  ///1 - Долг есть
  ///2 - Гена такое не запрограммировал, идите нахуй, после 1 идет 3 !!!!!
  ///3 - Дисциплина не пройдена
  ///4 - Дисциплина в разработке
  int? duty;
  String? description;
  List<AttestationModel>? attestation;
  List<EduFilesModel>? eduFiles;

  DisciplineModel({this.name, this.attestation, this.eduFiles, this.description, this.id});

  DisciplineModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    name = json['name'];
    duty = json['duty_new'];
    description = json['description'] ?? 'Нет данных';
    if (json['attestation'] != null) {
      attestation = [];
      json['attestation'].forEach((v) {
        attestation!.add(AttestationModel.fromJson(v));
      });
    }
    if (json['edu_files'] != null) {
      eduFiles = [];
      json['edu_files'].forEach((v) {
        eduFiles!.add(EduFilesModel.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['id'] = id;
    data['name'] = name;
    if (attestation != null) {
      data['attestation'] = attestation!.map((v) => v.toJson()).toList();
    }
    if (eduFiles != null) {
      data['edu_files'] = eduFiles!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class AttestationModel {
  String? name;
  String? grade;
  String? date;
  String? teacher;

  AttestationModel({this.name, this.grade, this.date, this.teacher});

  AttestationModel.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    grade = json['grade'];
    date = json['date'];
    teacher = json['teacher'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    data['name'] = name;
    data['grade'] = grade;
    data['date'] = date;
    data['teacher'] = teacher;
    return data;
  }
}

class EduFilesModel {
  String? name;
  String? author;
  String? type;
  String? url;
  String? bookId;

  EduFilesModel({this.name, this.author, this.type, this.url, this.bookId});

  EduFilesModel.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    author = json['author'];
    type = json['type'];
    url = json['url'];
    bookId = json['book_id'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['name'] = name;
    data['author'] = author;
    data['type'] = type;
    data['url'] = url;
    data['book_id'] = bookId;
    return data;
  }
}