import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:tusur_fdo/global_widgets/helper_widget.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tusur_fdo/global_widgets/project_text.dart';
import 'package:tusur_fdo/models/curator_model.dart';
import 'package:tusur_fdo/models/payment_model.dart';
import 'package:tusur_fdo/screens/paymnet_screen/cubit/payment_screen_cubit.dart';
import 'package:tusur_fdo/screens/paymnet_screen/widgets/payment_container.dart';

class PaymentBody extends StatefulWidget {
  final List<PaymentModel> payments;
  final CuratorModel? curator;
  final bool isPlan;

  const PaymentBody({Key? key, required this.payments, required this.curator, this.isPlan = false})
      : super(key: key);

  @override
  _PaymentBodyState createState() => _PaymentBodyState();
}

class _PaymentBodyState extends State<PaymentBody> {

  RefreshController _refreshController = RefreshController();

  void _onRefresh() async{
    BlocProvider.of<PaymentScreenCubit>(context).getPayments();
  }

  @override
  Widget build(BuildContext context) {
    double sum = 0;
    if(_refreshController.isRefresh){
      _refreshController.refreshCompleted();
    }
    for (PaymentModel elm in widget.payments) {
      sum += elm.sum!;
    }
    return SmartRefresher(
      controller: _refreshController,
      onRefresh: _onRefresh,
      header: CustomHeader(
        builder: (context, state){
          return SizedBox(height: 55.w,child: Center(child: CupertinoActivityIndicator()));
        },
      ),
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.w),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 20.w,
              ),
              if(widget.curator !=null)...[
                HelperWidget(
                  title: 'Ваш личный куратор:',
                  curator: widget.curator!,
                  isPayment: true,
                ),
                SizedBox(
                  height: 15.w,
                ),
              ],
              Row(
                children: [
                  ProjectText(
                    text: 'Сумма: ',
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                  ProjectText(
                    text: '$sum рублей',
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ],
              ),
              SizedBox(
                height: 12.w,
              ),
              Column(
                children: List.generate(
                  widget.payments.length,
                  (index) => Column(
                    children: [
                      PaymentContainer(
                        payment: widget.payments[index],
                        index: index + 1,
                        isPlan: widget.isPlan,
                      ),
                      SizedBox(
                        height: 10.w,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                height: 40.w,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
