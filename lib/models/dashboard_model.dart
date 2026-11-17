import 'dart:developer';

import 'package:tusur_fdo/models/all_time_progress_model.dart';
import 'package:tusur_fdo/models/current_progress_model.dart';
import 'package:tusur_fdo/models/notoficatoin_model.dart';
import 'package:tusur_fdo/models/profile_model.dart';
import 'package:tusur_fdo/models/sdudutylist_model.dart';

class DashboardModel {
  String? name;
  NotificationModel? notification;
  bool? isPush;

  //Долг по оплате
  String? payDuty;

  //Долги по предметам  на главный экрана
  List<EduDutyListModel?>? eduDutyList;

  //Событие
  String? event;

  //Время до сессии
  String? session;

  //Список предметов на текущий семест
  CurrentProgressModel? currentProgress;

  // Прогресс по каждому из семестров
  AllTimeProgressModel? allTimeProgress;

  ProfileModel? profile;

  //Поле отвечающее за отрисовку главного экрана
  bool? statusScreen = false;

  DashboardModel(
      {this.name,
      this.notification,
      this.isPush,
      this.payDuty,
      this.eduDutyList,
      this.event,
      this.session,
      this.currentProgress,
      this.allTimeProgress,
      this.profile,
      this.statusScreen});

  DashboardModel.fromJson(Map<String, dynamic> json) {
    name = json['name'];
    notification = (json['notification'] != null
        ? new NotificationModel.fromJson(json['notification'])
        : null) as NotificationModel?;
    isPush = json['is_push'];
    payDuty = json['pay_duty'];
    event = json['event'];
    session = json['session'];
    currentProgress = json['current_progress'] != null
        ? new CurrentProgressModel.fromJson(json['current_progress'])
        : null;
    allTimeProgress = json['all_time_progress'] != null
        ? new AllTimeProgressModel.fromJson(json['all_time_progress'])
        : null;
    profile = json['profile'] != null
        ? new ProfileModel.fromJson(json['profile'])
        : null;
    if (json["edu_duty_list"] != null) {
      eduDutyList = [];
      log(json['edu_duty_list'].toString());
      json['edu_duty_list'].forEach((v) {
        eduDutyList!.add(EduDutyListModel.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['name'] = this.name;
    if (this.notification != null) {
      data['notification'] = this.notification!.toJson();
    }
    data['is_push'] = this.isPush;
    data['pay_duty'] = this.payDuty;
    if (this.eduDutyList != null) {
      data['edu_duty_list'] =
          this.eduDutyList!.map((v) => v!.toJson()).toList();
    }
    data['event'] = this.event;
    data['session'] = this.session;
    if (this.currentProgress != null) {
      data['current_progress'] = this.currentProgress!.toJson();
    }
    data['all_time_progress'] = this.allTimeProgress;
    if (this.profile != null) {
      data['profile'] = this.profile!.toJson();
    }
    return data;
  }
}
