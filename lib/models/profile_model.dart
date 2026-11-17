import 'package:tusur_fdo/models/curator_model.dart';

class ProfileModel {
  String? fio;
  String? photo;
  String? birthday;
  String? address;
  String? intAddress;
  String? region;
  String? email;
  String? kafedra;
  String? direction;
  String? group;
  String? course;
  String? eduPlan;
  String? variantCode;
  String? manager;
  String? contract;
  int? eduCost;
  String? studentBook;
  String? document;
  String? education;
  CuratorModel? curatorEdu;
  CuratorModel? curatorPay;
  String? supportEmail;
  String? supportPhone;
  String? studentGuide;

  ProfileModel(
      {this.fio,
        this.photo,
        this.birthday,
        this.address,
        this.intAddress,
        this.region,
        this.email,
        this.kafedra,
        this.direction,
        this.group,
        this.course,
        this.eduPlan,
        this.variantCode,
        this.manager,
        this.contract,
        this.eduCost,
        this.studentBook,
        this.document,
        this.education,
        this.curatorEdu,
        this.curatorPay,
        this.supportEmail,
        this.studentGuide, this.supportPhone});

  ProfileModel.fromJson(Map<String, dynamic> json) {
    fio = json['fio'];
    photo = json['photo'];
    birthday = json['birthday'];
    address = json['address'];
    intAddress = json['int_address'] ?? "";
    region = json['region'];
    email = json['email'];
    kafedra = json['kafedra'];
    direction = json['direction'];
    group = json['group'];
    course = json['course'];
    eduPlan = json['edu_plan'];
    variantCode = json['variant_code'];
    manager = json['manager'];
    contract = json['contract'];
    eduCost = json['edu_cost'];
    studentBook = json['student_book'];
    document = json['document'];
    education = json['education'];
    curatorEdu = json['curator_edu'] != null
        ? new CuratorModel.fromJson(json['curator_edu'])
        : null;
    curatorPay = json['curator_pay'] != null
        ? new CuratorModel.fromJson(json['curator_pay'])
        : null;
    supportEmail = json['support_email'];
    supportPhone = json['student_phone'];
    studentGuide = json['student_guide'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['fio'] = this.fio;
    data['photo'] = this.photo;
    data['birthday'] = this.birthday;
    data['address'] = this.address;
    data['int_address'] = this.intAddress;
    data['region'] = this.region;
    data['email'] = this.email;
    data['kafedra'] = this.kafedra;
    data['direction'] = this.direction;
    data['group'] = this.group;
    data['course'] = this.course;
    data['edu_plan'] = this.eduPlan;
    data['variant_code'] = this.variantCode;
    data['manager'] = this.manager;
    data['contract'] = this.contract;
    data['edu_cost'] = this.eduCost;
    data['student_book'] = this.studentBook;
    data['document'] = this.document;
    data['education'] = this.education;
    if (this.curatorEdu != null) {
      data['curator_edu'] = this.curatorEdu!.toJson();
    }
    if (this.curatorPay != null) {
      data['curator_pay'] = this.curatorPay!.toJson();
    }
    data['support_email'] = this.supportEmail;
    data['student_phone'] = this.supportPhone;
    data['student_guide'] = this.studentGuide;
    return data;
  }
}