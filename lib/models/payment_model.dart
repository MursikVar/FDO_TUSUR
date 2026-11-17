
class PaymentModel {
  String? paymentId;
  String? city;
  String? date;
  double? sum;
  String? type;
  String? description;
  String? cardPaymentLink;
  String? qrPaymentLink;
  String? codePaymentLink;

  PaymentModel(
      {this.paymentId,
        this.city,
        this.date,
        this.sum,
        this.type,
        this.description,
        this.cardPaymentLink,
        this.qrPaymentLink,
        this.codePaymentLink});

  PaymentModel.fromJson(Map<String, dynamic> json) {
    paymentId = json['ID'];
    // city = json['city'];
    date = json['PaymentDate'];
    print(json['PaymentSumInRub'].toString().replaceAll(',', '.'));
    sum = double.parse(json['PaymentSumInRub'].toString().replaceAll(',', '.'));
    type = json['Type'];
    description = json['PaymentDestination'];
    cardPaymentLink = json['cardPaymentLink'];
    qrPaymentLink = json["qrPaymentLink"];
    codePaymentLink = json[" codePaymentLink"];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['ID'] = this.paymentId;
    // data['city'] = this.city;
    data['PaymentDate'] = this.date;
    data['PaymentSumInRub'] = this.sum;
    data['Type'] = this.type;
    data['PaymentDestination'] = this.description;
    data['cardPaymentLink'] = cardPaymentLink;
    data["qrPaymentLink"] = qrPaymentLink;
    data[" codePaymentLink"] = codePaymentLink;
    return data;
  }
}