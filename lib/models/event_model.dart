class EventModel {
  List<Webinars>? webinars;
  List<Sessions>? sessions;
  List<Notifications>? notifications;
  List<News>? news;

  EventModel({this.webinars, this.sessions, this.notifications, this.news});

  EventModel.fromJson(Map<String, dynamic> json) {
    if (json['webinars'] != null) {
      webinars = [];
      json['webinars'].forEach((v) {
        webinars!.add(Webinars.fromJson(v));
      });
    }
    if (json['sessions'] != null) {
      sessions = [];
      json['sessions'].forEach((v) {
        sessions!.add(Sessions.fromJson(v));
      });
    }
    if (json['notifications'] != null) {
      notifications = [];
      json['notifications'].forEach((v) {
        notifications!.add(Notifications.fromJson(v));
      });
    }
    if (json['news'] != null) {
      news = [];
      json['news'].forEach((v) {
        news!.add(News.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = Map<String, dynamic>();
    if (this.webinars != null) {
      data['webinars'] = this.webinars!.map((v) => v.toJson()).toList();
    }
    if (this.sessions != null) {
      data['sessions'] = this.sessions!.map((v) => v.toJson()).toList();
    }
    if (this.notifications != null) {
      data['notifications'] =
          this.notifications!.map((v) => v.toJson()).toList();
    }
    if (this.news != null) {
      data['news'] = this.news!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class News {
  int? id;
  String? title;
  String? date;

  News({this.title, this.date, this.id});

  News.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    title = json['title'];
    date = json['date'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['id'] = this.id;
    data['title'] = this.title;
    data['date'] = this.date;
    return data;
  }
}

class Webinars {
  String? webinarId;
  String? type;
  String? discipline;
  String? teacher;
  String? theme;
  String? startDateTime;
  String? finishDateTime;
  String? link;
  String? lincRec;

  Webinars(
      {this.webinarId,
      this.type,
      this.discipline,
      this.teacher,
      this.theme,
      this.startDateTime,
      this.finishDateTime,
      this.link,
      this.lincRec});

  Webinars.fromJson(Map<String, dynamic> json) {
    webinarId = json['webinar_id'];
    type = json['type'];
    discipline = json['discipline'];
    teacher = json['teacher'];
    theme = json['theme'];
    startDateTime = json['start_date_time'];
    finishDateTime = json['finish_date_time'];
    link = json['link'];
    lincRec = json['linc_rec'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['webinar_id'] = this.webinarId;
    data['type'] = this.type;
    data['discipline'] = this.discipline;
    data['teacher'] = this.teacher;
    data['theme'] = this.theme;
    data['start_date_time'] = this.startDateTime;
    data['finish_date_time'] = this.finishDateTime;
    data['link'] = this.link;
    data['linc_rec'] = this.lincRec;
    return data;
  }
}

class Sessions {
  String? sessionType;
  String? sessionID;
  String? dateStart;
  String? dateEnd;
  String? appear;
  String? extended;
  String? dateSemBegin;
  String? dateSemEnd;
  String? type;
  String? season;

  Sessions(
      {this.sessionType,
      this.sessionID,
      this.dateStart,
      this.dateEnd,
      this.appear,
      this.extended,
      this.dateSemBegin,
      this.dateSemEnd,
      this.type,
      this.season});

  Sessions.fromJson(Map<String, dynamic> json) {
    sessionType = json['sessionType'];
    sessionID = json['sessionID'];
    dateStart = json['dateStart'];
    dateEnd = json['dateEnd'];
    appear = json['appear'];
    extended = json['extended'];
    dateSemBegin = json['dateSemBegin'];
    dateSemEnd = json['dateSemEnd'];
    type = json['type'];
    season = json['season'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['sessionType'] = this.sessionType;
    data['sessionID'] = this.sessionID;
    data['dateStart'] = this.dateStart;
    data['dateEnd'] = this.dateEnd;
    data['appear'] = this.appear;
    data['extended'] = this.extended;
    data['dateSemBegin'] = this.dateSemBegin;
    data['dateSemEnd'] = this.dateSemEnd;
    data['type'] = this.type;
    data['season'] = this.season;
    return data;
  }
}

class Notifications {
  int? notificationId;
  String? studentId;
  String? title;
  String? body;
  String? dateTime;

  Notifications(
      {this.notificationId,
      this.studentId,
      this.title,
      this.body,
      this.dateTime});

  Notifications.fromJson(Map<String, dynamic> json) {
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
