import 'package:tusur_fdo/models/messenger_model.dart';

class CuratorModel {
  String? lastName;
  String? firstName;
  String? secondName;
  String? email;
  String? phone;
  String? phoneInternal;
  String? phoneHot;
  String? social;
  String? skype;
  String? photo;
  List<MessengerModel>? messengers;

  CuratorModel(
      {this.lastName,
        this.firstName,
        this.secondName,
        this.email,
        this.phone,
        this.phoneInternal,
        this.phoneHot,
        this.social,
        this.skype,
        this.photo,
        this.messengers});

  CuratorModel.fromJson(Map<String, dynamic> json) {
    lastName = json['lastName'];
    firstName = json['firstName'];
    secondName = json['secondName'];
    email = json['email'];
    phone = json['phone'];
    social = json['social'] == null ? "": json['social'];
    skype = json['skype']== null ? "": json['skype'];
    phoneInternal = json['phoneInternal'];
    phoneHot = json['phoneHot'];
    photo = json['photo'];
    if (json['messengers'] != null) {
      messengers = [];
      json['messengers'].forEach((v) {
        if (v != null){
          messengers!.add(MessengerModel.fromJson(v));
        }

      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['lastName'] = lastName;
    data['firstName'] = firstName;
    data['secondName'] = secondName;
    data['email'] = email;
    data['phone'] = phone;
    data['phoneInternal'] = phoneInternal;
    data['phoneHot'] = phoneHot;
    data['photo'] = photo;
    if (messengers != null) {
      data['messengers'] = messengers!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}