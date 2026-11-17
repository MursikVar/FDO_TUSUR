class NotificationModel {
  int? notificationId;
  String? studentId;
  String? title;
  String? body;
  String? dateTime;

  NotificationModel(
      {this.notificationId,
        this.studentId,
        this.title,
        this.body,
        this.dateTime});

  NotificationModel.fromJson(Map<String, dynamic> json) {
    notificationId = json['notification_id'];
    studentId = json['student_id'];
    title = json['title'];
    body = json['body'];
    dateTime = json['date_time'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['notification_id'] = this.notificationId;
    data['student_id'] = this.studentId;
    data['title'] = this.title;
    data['body'] = this.body;
    data['date_time'] = this.dateTime;
    return data;
  }
}