import 'dart:convert';
import 'dart:developer';

import 'package:eticon_api/eticon_api.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';
import 'package:tusur_fdo/global_utils/project_const.dart';
import 'package:tusur_fdo/models/curator_model.dart';
import 'package:tusur_fdo/models/links_model.dart';
import 'package:tusur_fdo/models/payment_model.dart';
import 'package:tusur_fdo/screens/paymnet_screen/cubit/payment_screen_state.dart';

class PaymentScreenCubit extends Cubit<PaymentScreenState> {
  PaymentScreenCubit() : super(PaymentLoadingScreenState());

  Future<void> getPayments() async {
    try {
      Map<String, dynamic> response =
          await Api.get('payments', isAuth: true);
      List<PaymentModel> plan = [];
      List<PaymentModel> fact = [];
      LinksModel links = LinksModel(
          cardPaymentLink: response["cardPaymentLink"],
          qrPaymentLink: response["qrPaymentLink"],
          codePaymentLink: response["codePaymentLink"],
      receiptLink: response['receiptLink'],
          requisitesLink: response['requisitesLink']);
      GetStorage().write(ProjectConsts.PAYMENT_JSON, jsonEncode(response));
      for (Map<String, dynamic> elm in response['payment_plan']) {
        plan.add(PaymentModel.fromJson(elm));
      }
      for (Map<String, dynamic> elm in response['payment_fact']) {
        fact.add(PaymentModel.fromJson(elm));
      }
      emit(PaymentLoadedScreenState(
        plan: plan,
        fact: fact,
        curator: response['curator'] == null ? null : CuratorModel.fromJson(response['curator']),
        links:  links
      ));
    } on APIException catch (error) {
      emit(PaymentErrorScreenState());
      String? cash = GetStorage().read(ProjectConsts.PAYMENT_JSON);
      if (cash != null) {
        Map<String, dynamic> response = jsonDecode(cash);
        List<PaymentModel> plan = [];
        List<PaymentModel> fact = [];
        log("cash не равен нулю");
        log(cash, name:"PAYMENT CASH");
        for (Map<String, dynamic> elm in response['payment_plan']) {
          plan.add(PaymentModel.fromJson(elm));
        }
        for (Map<String, dynamic> elm in response['payment_fact']) {
          fact.add(PaymentModel.fromJson(elm));
        }
        LinksModel links = LinksModel(
            cardPaymentLink: response["cardPaymentLink"],
            qrPaymentLink: response["qrPaymentLink"],
            codePaymentLink: response["codePaymentLink"],
        receiptLink: response['receiptLink'],
        requisitesLink: response['requisitesLink']);
        emit(PaymentLoadedScreenState(
          plan: plan,
          fact: fact,
          curator: CuratorModel.fromJson(response['curator']),
          links: links

        ));
      } else {
        emit(PaymentErrorScreenState());
      }
    }
  }
}
