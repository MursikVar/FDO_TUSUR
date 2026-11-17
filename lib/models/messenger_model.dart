class MessengerModel {
  String? wa;
  String? tlg;
  String? vbr;

  MessengerModel({this.wa, this.tlg, this.vbr});

  MessengerModel.fromJson(Map<String, dynamic> json) {
    wa = json['wa'] == null ? "": json['wa'];
    tlg = json['tlg'] == null ? "": json['tlg'];
    vbr = json['vbr'] == null ? "": json['vbr'];

  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['wa'] = this.wa;
    data['tlg'] = this.tlg;
    data['vbr'] = this.vbr;
    return data;
  }
}