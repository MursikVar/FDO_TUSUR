import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:intl/intl.dart';
import 'package:tusur_fdo/global_utils/project_colors.dart';
import 'package:tusur_fdo/global_widgets/base_container.dart';
import 'package:tusur_fdo/global_widgets/project_text.dart';
import 'package:tusur_fdo/models/payment_model.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PaymentContainer extends StatefulWidget {
  final PaymentModel payment;
  final int index;
  final bool isPlan;

  const PaymentContainer({Key? key, required this.payment, this.index = 0, this.isPlan = false}) : super(key: key);

  @override
  _PaymentContainerState createState() => _PaymentContainerState();
}

class _PaymentContainerState extends State<PaymentContainer> {
  RegExp reg = RegExp('(просрочен)');
  Color payColor = Colors.white;
  @override
  void initState() {
    if(reg.hasMatch(widget.payment.description.toString())){
      payColor = ProjectColors.redPay;
    }else if(widget.payment.type == "Прогноз") {
      payColor = ProjectColors.greenPay;
    }else {
      payColor = Colors.white;
    }
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return BaseContainer(
      color: payColor,
      child: Padding(
        padding: EdgeInsets.all(10.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ProjectText(
                  text: '№${widget.index}',
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if(widget.isPlan)
                      ProjectText(
                        text: 'Оплатить до: ',
                        fontWeight: FontWeight.w500,
                        fontSize: 10,
                        height: 0.95,
                        color: ProjectColors.mainText,
                      ),
                    ProjectText(
                      text: widget.payment.date!,
                      fontWeight: FontWeight.w500,
                      fontSize: 10,
                      color: ProjectColors.helpText,
                    ),
                  ],
                ),
              ],
            ),
            SizedBox(
              height: 5.w,
            ),
            ProjectText(
              text: 'Назначение платежа: ${widget.payment.description}',
              fontWeight: FontWeight.w500,
              fontSize: 12,
              color: ProjectColors.mainText,
            ),
            SizedBox(
              height: 5.w,
            ),
            ProjectText(
              text: 'Сумма: ${widget.payment.sum}',
              fontWeight: FontWeight.w500,
              fontSize: 12,
              color: ProjectColors.mainText,
            ),
          ],
        ),
      ),
    );
  }
}
