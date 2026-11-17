import 'package:tusur_fdo/models/curator_model.dart';
import 'package:tusur_fdo/models/links_model.dart';
import 'package:tusur_fdo/models/payment_model.dart';

abstract class PaymentScreenState {}

class PaymentInitScreenState extends PaymentScreenState {}

class PaymentErrorScreenState extends PaymentScreenState {}

class PaymentLoadingScreenState extends PaymentScreenState {}

class PaymentLoadedScreenState extends PaymentScreenState {
  final List<PaymentModel> plan;
  final List<PaymentModel> fact;
  final CuratorModel? curator;
  final LinksModel links;

  PaymentLoadedScreenState(
      {required this.fact,
      required this.plan,
      required this.curator,
      required this.links});
}
