
// import 'package:appmetrica_plugin/appmetrica_plugin.dart';
import 'package:eticon_api/eticon_api.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/painting.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/src/extension_navigation.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:tusur_fdo/global_utils/project_colors.dart';
import 'package:tusur_fdo/global_utils/project_icons.dart';
import 'package:tusur_fdo/global_widgets/error_screen.dart';
import 'package:tusur_fdo/global_widgets/project_appbar.dart';
import 'package:tusur_fdo/global_widgets/tab_bar/project_tab.dart';
import 'package:tusur_fdo/global_widgets/tab_bar/project_tab_bar.dart';
import 'package:tusur_fdo/global_widgets/project_text.dart';
import 'package:tusur_fdo/screens/paymnet_screen/cubit/payment_screen_cubit.dart';
import 'package:tusur_fdo/screens/paymnet_screen/cubit/payment_screen_state.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:tusur_fdo/screens/paymnet_screen/widgets/floating_menu_button/floating_menu_button.dart';
import 'package:tusur_fdo/screens/paymnet_screen/widgets/paymnet_body.dart';
import 'package:get/get_navigation/src/routes/transitions_type.dart' as tr;
import 'package:tusur_fdo/screens/web_view_screen/web_view_screen.dart';

class PaymentScreen extends StatefulWidget {
  const PaymentScreen({Key? key}) : super(key: key);

  @override
  _PaymentScreenState createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen>
    with SingleTickerProviderStateMixin {
  late Animation<double> _animation;
  late AnimationController _animationController;
  bool isOpen = false;
  bool showButton = true;
  String? cardPaymentLink;
  String?  qrPaymentLink;
  String?  codePaymentLink;
  String?  receiptLink;
  String?  requisitesLink;
 late TabController controller;
  @override
  void initState() {
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 260),
    );

    final curvedAnimation =
        CurvedAnimation(curve: Curves.easeInOut, parent: _animationController);
    _animation = Tween<double>(begin: 0, end: 1).animate(curvedAnimation);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: ProjectAppbar(
          title: 'Платежи',
          tabBar: ProjectTabBar(
            tabs: const [
              ProjectTab(
                text: 'Планируемые',
                right: 12,
                left: 15,
              ),
              ProjectTab(
                text: 'Фактические',
                left: 13,
                right: 15,
              ),
            ],
          ),
        ),
        body: BlocConsumer<PaymentScreenCubit, PaymentScreenState>(
          builder: (context, state) {
            if (state is PaymentLoadingScreenState) {
              BlocProvider.of<PaymentScreenCubit>(context).getPayments();
              return const Center(child: CupertinoActivityIndicator());
            }
            if (state is PaymentErrorScreenState) {
              return ErrorScreen(
                onPressed: () {
                  BlocProvider.of<PaymentScreenCubit>(context)
                      .emit(PaymentLoadingScreenState());
                },
              );
            }
            if (state is PaymentLoadedScreenState) {
              cardPaymentLink = state.links.cardPaymentLink;
              qrPaymentLink = state.links.qrPaymentLink;
              codePaymentLink = state.links.codePaymentLink;
              receiptLink = state.links.receiptLink;
              requisitesLink = state.links.requisitesLink;
              return TabBarView(
                children: [
                  PaymentBody(
                    payments: state.plan,
                    curator: state.curator,
                    isPlan: true,
                  ),
                  PaymentBody(payments: state.fact, curator: state.curator),
                ],
              );
            }
            return Container();
          },
          listener: (context, state){
            if (state is PaymentLoadedScreenState){
              setState((){
                cardPaymentLink = state.links.cardPaymentLink;
                qrPaymentLink = state.links.qrPaymentLink;
                codePaymentLink = state.links.codePaymentLink;
                receiptLink = state.links.receiptLink;
                requisitesLink = state.links.requisitesLink;
              });
            }
          }

        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.endFloat,
        floatingActionButton: BlocProvider.of<PaymentScreenCubit>(context).state is PaymentLoadedScreenState
            ? FloatingMenuButton(
                items: [
                  // Floating action menu item
                  if(cardPaymentLink != "")... [
                  Bubble(
                    title: "Карта",
                    is24: false,
                    onPress: () {
                      // AppMetrica.reportEvent('Оплатить картой');
                      setState(() {
                        isOpen = false;
                      });
                      Get.to(
                        () => WebViewScreen(
                            title: "Оплата по карте",
                            url: cardPaymentLink! + Api.token!,
                            isQR: false,),
                        transition: tr.Transition.cupertino,
                        popGesture: true,
                      );
                      _animationController.reverse();
                    },
                    icon: ProjectIcons.card,
                  ) ],
                  Bubble(
                    title: "QR-Код",
                    onPress: () async {
                      // AppMetrica.reportEvent('Оплата по QR коду');
                      setState(() {
                        isOpen = false;
                      });
                        Get.to(
                              () => WebViewScreen(
                              title: "Оплата по QR коду",
                              url: qrPaymentLink! + Api.token!,
                              isQR: true ),
                          transition: tr.Transition.cupertino,
                          popGesture: true,
                        );

                      _animationController.reverse();
                    },
                    icon: ProjectIcons.qr,
                  ),
                  Bubble(
                    title: "По платежному коду",
                    onPress: () {
                      // AppMetrica.reportEvent('Оплата по платежному коду');
                      setState(() {
                        isOpen = false;
                      });
                      Get.to(
                            () => WebViewScreen(
                            title: "Оплата по коду",
                            url:  codePaymentLink! + Api.token!,
                              isQR: false,
                            ),
                        transition: tr.Transition.cupertino,
                        popGesture: true,
                      );
                      _animationController.reverse();
                    },
                    icon: ProjectIcons.numeric,
                  ),
                  Bubble(
                    title: "По реквизитам",
                    onPress: () async {
                      // AppMetrica.reportEvent('Оплата по QR коду');
                      setState(() {
                        isOpen = false;
                      });
                      Get.to(
                            () => WebViewScreen(
                            title: "По реквизитам",
                            url: requisitesLink! + Api.token!,
                            isQR: false ),
                        transition: tr.Transition.cupertino,
                        popGesture: true,
                      );

                      _animationController.reverse();
                    },
                    icon: ProjectIcons.document,
                  ),
                  Bubble(
                    title: "Квитанция на оплату",
                    is24: true,
                    onPress: () {
                      // AppMetrica.reportEvent('Квитанция на оплату');
                      setState(() {
                        isOpen = false;
                      });
                      Get.to(
                            () => WebViewScreen(
                            title: "Квитанция на оплату",
                            url: receiptLink! + Api.token!,
                            isQR: false,),
                        transition: tr.Transition.cupertino,
                        popGesture: true,
                      );
                      _animationController.reverse();
                    },
                    icon: ProjectIcons.printer,
                  ),
                ],
                animation: _animation,
                onPress: () {
                  if (_animationController.isCompleted) {
                    _animationController.reverse();
                    setState(() {
                      isOpen = false;
                    });
                  } else {
                    _animationController.forward();
                    setState(() {
                      isOpen = true;
                    });
                  }
                },
                icon: !isOpen
                    ? Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SvgPicture.asset(
                            ProjectIcons.card,
                            width: 20.w,
                            height: 16.w,
                            color: ProjectColors.white,
                          ),
                          SizedBox(
                            height: 2.w,
                          ),
                          ProjectText(
                            text: 'Оплатить',
                            fontWeight: FontWeight.w600,
                            fontSize: 10,
                            color: ProjectColors.white,
                          ),
                        ],
                      )
                    : SvgPicture.asset(
                        ProjectIcons.close,
                        width: 40.w,
                        height: 40.w,
                        color: ProjectColors.white,
                      ),
                backgroundColor: ProjectColors.blue,
              )
            : null,
      ),
    );
  }
}
