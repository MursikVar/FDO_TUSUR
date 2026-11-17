import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tusur_fdo/screens/paymnet_screen/cubit/payment_screen_cubit.dart';
import 'package:tusur_fdo/screens/paymnet_screen/payment_screen.dart';

class PaymentScreenProvider extends StatelessWidget {
  const PaymentScreenProvider({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocProvider<PaymentScreenCubit>(
      create: (context) => PaymentScreenCubit(),
      child: const PaymentScreen(),
    );
  }
}
