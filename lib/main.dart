// import 'dart:developer';
// import 'dart:io';
// import 'package:eticon_api/eticon_api.dart';
// import 'package:firebase_messaging/firebase_messaging.dart';
// import 'package:flutter/cupertino.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:flutter_svg/svg.dart';
// import 'package:get/get.dart';
// import 'package:get_storage/get_storage.dart';
// // import 'package:sentry_flutter/sentry_flutter.dart';
// import 'package:tusur_fdo/global_utils/nav_bar_cubit/nav_bar_state.dart';
// import 'package:tusur_fdo/global_utils/singletons/cubit_st.dart';
// import 'package:tusur_fdo/global_utils/singletons/discipline_history_st.dart';
// import 'package:tusur_fdo/global_widgets/error_screen.dart';
// import 'package:tusur_fdo/screens/auth_screen/auth_screen_provider.dart';
// import 'package:tusur_fdo/screens/auth_screen/cubit/auth_screen_cubit.dart';
// import 'package:tusur_fdo/screens/dashboard_screen/cubit/bottom_sheet_cubit/bottom_sheet_widget_cubit.dart';
// import 'package:tusur_fdo/screens/dashboard_screen/cubit/dashboard_screen_cubit.dart';
// import 'package:tusur_fdo/screens/dashboard_screen/dashboard_screen_cubit_provider.dart';
// import 'package:tusur_fdo/screens/education_screen/cubit/education_screen_cubit.dart';
// import 'package:tusur_fdo/screens/education_screen/education_screen.dart';
// import 'package:tusur_fdo/screens/event_screen/cubit/event_screen_cubit.dart';
// import 'package:tusur_fdo/screens/event_screen/event_screen.dart';
// import 'package:tusur_fdo/screens/my_app_screen/cubit/cb_my_app.dart';
// import 'package:tusur_fdo/screens/my_app_screen/cubit/st_my_app.dart';
// import 'package:tusur_fdo/screens/paymnet_screen/cubit/payment_screen_cubit.dart';
// import 'package:tusur_fdo/screens/paymnet_screen/payment_screen.dart';
// import 'global_utils/nav_bar_cubit/nav_bar_cubit.dart';
// import 'global_utils/project_colors.dart';
// import 'global_utils/project_const.dart';
// import 'global_utils/project_icons.dart';
// import 'package:firebase_core/firebase_core.dart';
// // import 'package:appmetrica_plugin/appmetrica_plugin.dart';

// import 'global_widgets/error_widget.dart';

// ScrollController globalScroll = ScrollController();

// Future<void> main() async {
//   // await SentryFlutter.init(
//   //   (options) {
//   //     options.dsn =
//   //         'https://dba6fc1d163041b196389069de32c3e0@o1071053.ingest.sentry.io/6067685';
//   //     // Set tracesSampleRate to 1.0 to capture 100% of transactions for performance monitoring.
//   //     // We recommend adjusting this value in production.
//   //     options.tracesSampleRate = 1.0;
//   //   },
//   //   appRunner: () async {
//   //     try {
//   //       WidgetsFlutterBinding.ensureInitialized();
//   //       // HttpOverrides.global = new MyHttpOverrides(); //@todo: Не юзать в проде
//   //       await Firebase.initializeApp();
//   //       await GetStorage.init();
//   //       List<dynamic> disciplineHistory =
//   //           GetStorage().read('disciplineHistory') ?? [];
//   //       List<dynamic> disciptineIndexes =
//   //           GetStorage().read(ProjectConsts.HISTORY_INDEXES) ?? [];
//   //       GetStorage().write(ProjectConsts.REVERSE_ANIMATION, true);
//   //       // GetStorage().write(ProjectConsts.ANIMATING, true);
//   //       DisciplineHistoryST.instance.setHistory(disciplineHistory.cast<String>());
//   //       DisciplineHistoryST.instance
//   //           .setHistoryIndexes(disciptineIndexes.cast<int>());
//   //       SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
//   //         statusBarColor: Colors.transparent, // status bar color
//   //       ));
//   //       SystemChrome.setPreferredOrientations([
//   //         DeviceOrientation.portraitDown,
//   //         DeviceOrientation.portraitUp,
//   //       ]);
//   //
//         // await Api.init(
//         //     baseUrl: "https://devel.fdo.tusur.ru/mobile-api/yii2-app-basic/web", disableAllTestMode: false);
//         // Api.loadTokenFromMemory();
//   //
//   //       runApp(MyAppProvider());
//   //     }
//   //     catch (e){
//   //       log(e.toString());
//   //     }
//   //
//   //   },
//   // );
//   //
//   // AppMetrica.activate(
//   //     const AppMetricaConfig("7cca21fa-cceb-4ea5-b934-45281e55863e"));
//   WidgetsFlutterBinding.ensureInitialized();
//   await Firebase.initializeApp();
//   await GetStorage.init();
//   List<dynamic> disciplineHistory =
//       GetStorage().read('disciplineHistory') ?? [];
//   List<dynamic> disciptineIndexes =
//       GetStorage().read(ProjectConsts.HISTORY_INDEXES) ?? [];
//   GetStorage().write(ProjectConsts.REVERSE_ANIMATION, true);
//   // GetStorage().write(ProjectConsts.ANIMATING, true);
//   DisciplineHistoryST.instance.setHistory(disciplineHistory.cast<String>());
//   DisciplineHistoryST.instance.setHistoryIndexes(disciptineIndexes.cast<int>());
//   SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
//     statusBarColor: Colors.transparent, // status bar color
//   ));
//   SystemChrome.setPreferredOrientations([
//     DeviceOrientation.portraitDown,
//     DeviceOrientation.portraitUp,
//   ]);

//   await Api.init(
//     baseUrl: "https://mobile.study.tusur.ru",
//     globalTestMode: true,
//   );
//   Api.loadTokenFromMemory();
//   runApp(MyAppProvider());
// }

// class MyAppProvider extends StatelessWidget {
//   const MyAppProvider({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider<CbMyApp>(
//       create: (context) => CbMyApp(),
//       child: MyApp(),
//     );
//   }
// }

// class MyApp extends StatefulWidget {
//   @override
//   State<MyApp> createState() => _MyAppState();
// }

// class _MyAppState extends State<MyApp> {
//   // bool  isNoBlockApp = false;
//   // bool isError = false;
//   // String errorMessage = 'Произошла ошибка, попробуйте\nповторить позже';
//   //
//   // Future<void> crashApp() async {
//   //   try {
//   //     Map<String, dynamic> response =
//   //         await Api.get(method: 'get-app-state', testMode: false);
//   //     setState(() {
//   //       errorMessage = response['message'];
//   //       isNoBlockApp = response['state'];
//   //     });
//   //     log('${response['state']}', name: 'ANSWER');
//   //   } on APIException catch (error) {
//   //     setState(() {
//   //       isError = true;
//   //     });
//   //     // print(error.body);
//   //     // if (error.code == 404 && error.body.toString().isNotEmpty) {
//   //     //   log('${error.code}', name: 'ERROR');
//   //     // } else {
//   //     //   log('${error.code}', name: 'ERROR');
//   //     // }
//   //   }
//   // }

//   bool isFirst = true;

//   @override
//   void initState() {
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     log("Зашло в гвоно");
//     return ScreenUtilInit(
//       designSize: const Size(375, 812),
//       builder: () => Theme(
//         data: ThemeData(
//           splashColor: Colors.transparent,
//           highlightColor: Colors.transparent,
//           fontFamily: "AvenirNext",
//         ),
//         child: GetCupertinoApp(
//           theme: const CupertinoThemeData(
//             brightness: Brightness.light,
//           ),
//           localizationsDelegates: const [
//             DefaultMaterialLocalizations.delegate,
//             DefaultWidgetsLocalizations.delegate,
//             DefaultCupertinoLocalizations.delegate
//           ],
//           debugShowCheckedModeBanner: false,
//           title: 'ТУСУР ФДО',
//           // onInit: crashApp,
//           // home: MainScreenProvider(),
//           builder: (context, child) {
//             return MediaQuery(
//               child: child!,
//               data: MediaQuery.of(context).copyWith(textScaleFactor: 1.0),
//             );
//           },
//           home: BlocBuilder<CbMyApp, StMyApp>(

//             builder: (context, state) {
//             if (state is StMyAppInit) {
//               if (isFirst) {
//                 BlocProvider.of<CbMyApp>(context).getData();
//                 isFirst = false;
//               }
//             }
//             if (state is StMyAppLoading) {
//               return Center(child: CupertinoActivityIndicator());
//             }
//             if (state is StMyAppError) {
//               return ErrorScreen(
//                 onPressed: () {
//                   BlocProvider.of<CbMyApp>(context).getData();
//                 },
//               );
//             }
//             if (state is StMyAppCrash) {
//               return ErrorScreen(
//                 onPressed: () {
//                   if (GetPlatform.isIOS) {
//                     exit(0);
//                   } else if (GetPlatform.isAndroid) {
//                     SystemNavigator.pop();
//                   }

//                 },
//                 text: state.erMessage,
//                 isCrashApp: true,
//               );
//             }
//             if (state is StMyAppLoaded) {
//               return Api.tokenIsNotEmpty()
//                   ? MainScreenProvider()
//                   : AuthScreenProvider();
//             }
//             return Center(child: CupertinoActivityIndicator());
//           },),
//         ),
//       ),
//     );
//   }
// }

// class MainScreenProvider extends StatelessWidget {
//   @override
//   Widget build(BuildContext context) {
//     return MultiBlocProvider(providers: [
//       BlocProvider<NavBarCubit>(
//           create: (context) => CubitST.instance.navBarCubit),
//       BlocProvider<EventScreenCubit>(
//           create: (context) => CubitST.instance.event),
//       BlocProvider<DashboardScreenCubit>(
//           create: (context) => CubitST.instance.dashBoard),
//       BlocProvider<BottomSheetWidgetCubit>(
//           create: (context) => CubitST.instance.bottomSheetWidgetCubit),
//       BlocProvider<EducationScreenCubit>(
//           create: (context) => CubitST.instance.education),
//       BlocProvider<PaymentScreenCubit>(
//           create: (context) => CubitST.instance.payment),
//     ], child: MainScreen());
//   }
// }

// class MainScreen extends StatefulWidget {
//   @override
//   State<MainScreen> createState() => _MainScreenState();
// }

// class _MainScreenState extends State<MainScreen> {
//   int _selectedIndex = 0;

//   void _onItemTapped(int index) {
//     if (index == 2) {
//       BlocProvider.of<NavBarCubit>(context).setCurrenState(index, -1);
//       // AppMetrica.reportEvent('Учебный план');
//     } else {
//       BlocProvider.of<NavBarCubit>(context).setCurrenState(index, 0);
//       if (index == 0) {
//         // AppMetrica.reportEvent('Главный экран');
//       } else if (index == 1) {
//         // AppMetrica.reportEvent('События');
//       } else if (index == 3) {
//         // AppMetrica.reportEvent('Платежи');
//       }
//     }
//   }

//   late int initialIndex;
//   late List<Widget> screens;
//   late IndexController controller;

//   @override
//   void initState() {
//     controller = Get.put(IndexController(), tag: "tabber");
//     initFire();
//     initialIndex = 0;
//     screens = [
//       const DashboardScreenPrivoder(),
//       EventScreen(initialIndex: 0),
//       EducationScreen(
//         initialIndex: initialIndex,
//       ),
//       const PaymentScreen(),
//     ];
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return WillPopScope(
//       onWillPop: () async {
//         if (_selectedIndex == 0) {
//           return true;
//         } else {
//           BlocProvider.of<NavBarCubit>(context).setCurrenState(0, 0);
//           return false;
//         }
//       },
//       child: Scaffold(
//         bottomNavigationBar: Container(
//           child: BottomNavigationBar(
//             elevation: 0,
//             backgroundColor: ProjectColors.white,
//             type: BottomNavigationBarType.fixed,
//             selectedItemColor: ProjectColors.blue,
//             unselectedItemColor: ProjectColors.navBarElement,
//             selectedLabelStyle: const TextStyle(
//               fontSize: 10,
//               fontWeight: FontWeight.w500,
//             ),
//             unselectedLabelStyle: const TextStyle(
//               fontSize: 10,
//               fontWeight: FontWeight.w500,
//             ),
//             // backgroundColor: Colors.transparent,
//             items: <BottomNavigationBarItem>[
//               BottomNavigationBarItem(
//                 icon: SvgPicture.asset(ProjectIcons.home,
//                     color: getCurrentColor(0)),
//                 // icon: Icon(Icons.access_time, color: ProjectColors.black42),
//                 label: 'Главный',
//               ),
//               BottomNavigationBarItem(
//                 icon: Padding(
//                   padding: const EdgeInsets.all(2),
//                   child: SvgPicture.asset(ProjectIcons.event,
//                       color: getCurrentColor(1)),
//                 ),
//                 label: 'События',
//               ),
//               BottomNavigationBarItem(
//                 icon: SvgPicture.asset(ProjectIcons.studyPlan,
//                     color: getCurrentColor(2)),
//                 label: 'Учебный план',
//               ),
//               BottomNavigationBarItem(
//                 icon: SvgPicture.asset(ProjectIcons.payment,
//                     color: getCurrentColor(3)),
//                 label: 'Платежи',
//               ),
//             ],
//             currentIndex: _selectedIndex,
//             onTap: _onItemTapped,
//             enableFeedback: true,
//           ),
//         ),
//         body: BlocConsumer<NavBarCubit, NavBarState>(
//           builder: (context, state) {
//             if (state is NavBarCurrentState) {
//               if (state.tabBarIndex > 0) {
//                 log("Зашло в тоб бар 0");
//                 return EducationScreen(
//                   initialIndex: state.tabBarIndex,
//                 );
//               } else if (state.tabBarIndex == -1) {
//                 log("Зашло в тоб бар -1");
//                 GetStorage().write(ProjectConsts.EDUCATION_LISTNER, -1);
//                 return EducationScreen(initialIndex: -1);
//               } else {
//                 return screens[state.current];
//               }
//             }
//             if (state is NavBarNotifState) {
//               return EventScreen(initialIndex: state.initialIndex);
//             }
//             return screens[0];
//           },
//           listener: (context, state) {
//             if (state is NavBarCurrentState) {
//               setState(() {
//                 _selectedIndex = state.current;
//               });
//             }
//             if (state is NavBarNotifState) {
//               setState(() {
//                 _selectedIndex = 1;
//               });
//             }
//           },
//         ),
//         // This trailing comma makes auto-formatting nicer for build methods.
//       ),
//     );
//   }

//   //Позволяет выбрать цвет для элемента
//   Color getCurrentColor(int item) {
//     return item == _selectedIndex
//         ? ProjectColors.blue
//         : ProjectColors.navBarElement;
//   }

//   void firebaseBackgroundWorker() {
//     FirebaseMessaging.onMessageOpenedApp.listen((event) {
//       log(event.data.toString(), name: "Data");
//       if (event.data["type"] == 'edu') {
//         BlocProvider.of<NavBarCubit>(context).setCurrenState(2, 0);
//       }
//       if (event.data["type"] == "notify") {
//         BlocProvider.of<NavBarCubit>(context).setNotifyState(2);
//       }
//     });

//     FirebaseMessaging.instance.getInitialMessage().then((event) {
//       if (event != null) {
//         if (event.data["type"] == 'edu') {
//           BlocProvider.of<NavBarCubit>(context).setCurrenState(2, 0);
//         }

//         if (event.data["type"] == "notify") {
//           BlocProvider.of<NavBarCubit>(context).setNotifyState(2);
//         }
//       }
//     });
//   }

//   Future<void> initFire() async {
//     FirebaseMessaging messaging = FirebaseMessaging.instance;
//     print(await messaging.getToken());
//     // FirebaseMessaging.onBackgroundMessage(_firebaseMessagingBackgroundHandler);
//     await FirebaseMessaging.instance
//         .setForegroundNotificationPresentationOptions(
//       alert: true,
//       badge: true,
//       sound: true,
//     );
//     NotificationSettings settings = await messaging.requestPermission(
//       alert: true,
//       announcement: false,
//       badge: true,
//       carPlay: false,
//       criticalAlert: false,
//       provisional: false,
//       sound: true,
//     );
//     firebaseBackgroundWorker();
//   }

//   Future<void> _firebaseMessagingBackgroundHandler(
//       RemoteMessage message) async {
//     await Firebase.initializeApp();
//   }
// }

// class IndexController extends GetxController {
//   Rx<int> index = 0.obs;
// }

import 'dart:developer';
import 'dart:io';
import 'package:eticon_api/eticon_api.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:tusur_fdo/global_utils/nav_bar_cubit/nav_bar_state.dart';
import 'package:tusur_fdo/global_utils/singletons/cubit_st.dart';
import 'package:tusur_fdo/global_utils/singletons/discipline_history_st.dart';
import 'package:tusur_fdo/global_widgets/error_screen.dart';
import 'package:tusur_fdo/screens/auth_screen/auth_screen_provider.dart';
import 'package:tusur_fdo/screens/dashboard_screen/cubit/bottom_sheet_cubit/bottom_sheet_widget_cubit.dart';
import 'package:tusur_fdo/screens/dashboard_screen/cubit/dashboard_screen_cubit.dart';
import 'package:tusur_fdo/screens/dashboard_screen/dashboard_screen_cubit_provider.dart';
import 'package:tusur_fdo/screens/education_screen/cubit/education_screen_cubit.dart';
import 'package:tusur_fdo/screens/education_screen/education_screen.dart';
import 'package:tusur_fdo/screens/event_screen/cubit/event_screen_cubit.dart';
import 'package:tusur_fdo/screens/event_screen/event_screen.dart';
import 'package:tusur_fdo/screens/my_app_screen/cubit/cb_my_app.dart';
import 'package:tusur_fdo/screens/my_app_screen/cubit/st_my_app.dart';
import 'package:tusur_fdo/screens/paymnet_screen/cubit/payment_screen_cubit.dart';
import 'package:tusur_fdo/screens/paymnet_screen/payment_screen.dart';
import 'global_utils/nav_bar_cubit/nav_bar_cubit.dart';
import 'global_utils/project_colors.dart';
import 'global_utils/project_const.dart';
import 'global_utils/project_icons.dart';
import 'package:firebase_core/firebase_core.dart';

ScrollController globalScroll = ScrollController();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  await GetStorage.init();

  List<dynamic> disciplineHistory =
      GetStorage().read('disciplineHistory') ?? [];
  List<dynamic> disciptineIndexes =
      GetStorage().read(ProjectConsts.HISTORY_INDEXES) ?? [];

  GetStorage().write(ProjectConsts.REVERSE_ANIMATION, true);

  DisciplineHistoryST.instance.setHistory(disciplineHistory.cast<String>());
  DisciplineHistoryST.instance.setHistoryIndexes(disciptineIndexes.cast<int>());

  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
  ));

  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitDown,
    DeviceOrientation.portraitUp,
  ]);

  await Api.init(
    urls: ["https://mobile.study.tusur.ru"],
    globalTestMode: true,
  );

  // Api.loadTokenFromMemory(); // <-- Удалено, так как метода больше нет в eticon_api 2.x

  runApp(const MyAppProvider());
}

class MyAppProvider extends StatelessWidget {
  const MyAppProvider({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider<CbMyApp>(
      create: (context) => CbMyApp(),
      child: const MyApp(),
    );
  }
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    // Вызываем getData() после отрисовки первого кадра, чтобы не было побочки в build()
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CbMyApp>().getData();
    });
  }

  @override
  Widget build(BuildContext context) {
    log("Зашло в главный экран");
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      // 1. Новый коллбэк ScreenUtilInit
      builder: (context, child) => Theme(
        data: ThemeData(
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
          fontFamily: "AvenirNext",
        ),
        child: GetCupertinoApp(
          theme: const CupertinoThemeData(
            brightness: Brightness.light,
          ),
          localizationsDelegates: const [
            DefaultMaterialLocalizations.delegate,
            DefaultWidgetsLocalizations.delegate,
            DefaultCupertinoLocalizations.delegate
          ],
          debugShowCheckedModeBanner: false,
          title: 'ТУСУР ФДО',
          builder: (context, child) {
            return MediaQuery(
              // 2. textScaleFactor заменен на textScaler
              data: MediaQuery.of(context)
                  .copyWith(textScaler: const TextScaler.linear(1.0)),
              child: child!,
            );
          },
          home: BlocBuilder<CbMyApp, StMyApp>(
            builder: (context, state) {
              if (state is StMyAppLoading) {
                return const Center(child: CupertinoActivityIndicator());
              }
              if (state is StMyAppError) {
                return ErrorScreen(
                  onPressed: () {
                    context.read<CbMyApp>().getData();
                  },
                );
              }
              if (state is StMyAppCrash) {
                return ErrorScreen(
                  onPressed: () {
                    if (GetPlatform.isIOS) {
                      exit(0);
                    } else if (GetPlatform.isAndroid) {
                      SystemNavigator.pop();
                    }
                  },
                  text: state.erMessage,
                  isCrashApp: true,
                );
              }
              if (state is StMyAppLoaded) {
                return Api.tokenIsNotEmpty
                    ? const MainScreenProvider()
                    : const AuthScreenProvider();
              }
              return const Center(child: CupertinoActivityIndicator());
            },
          ),
        ),
      ),
    );
  }
}

class MainScreenProvider extends StatelessWidget {
  const MainScreenProvider({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<NavBarCubit>(
            create: (context) => CubitST.instance.navBarCubit),
        BlocProvider<EventScreenCubit>(
            create: (context) => CubitST.instance.event),
        BlocProvider<DashboardScreenCubit>(
            create: (context) => CubitST.instance.dashBoard),
        BlocProvider<BottomSheetWidgetCubit>(
            create: (context) => CubitST.instance.bottomSheetWidgetCubit),
        BlocProvider<EducationScreenCubit>(
            create: (context) => CubitST.instance.education),
        BlocProvider<PaymentScreenCubit>(
            create: (context) => CubitST.instance.payment),
      ],
      child: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    if (index == 2) {
      BlocProvider.of<NavBarCubit>(context).setCurrenState(index, -1);
    } else {
      BlocProvider.of<NavBarCubit>(context).setCurrenState(index, 0);
    }
  }

  late int initialIndex;
  late List<Widget> screens;
  late IndexController controller;

  @override
  void initState() {
    controller = Get.put(IndexController(), tag: "tabber");
    initFire();
    initialIndex = 0;
    screens = [
      DashboardScreenPrivoder(),
      EventScreen(initialIndex: 0),
      EducationScreen(initialIndex: initialIndex),
      PaymentScreen(),
    ];
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    // 3. WillPopScope заменен на PopScope
    return PopScope(
      canPop: _selectedIndex == 0,
      onPopInvokedWithResult: (didPop, result) async {
        if (didPop) return;
        BlocProvider.of<NavBarCubit>(context).setCurrenState(0, 0);
      },
      child: Scaffold(
        bottomNavigationBar: Container(
          child: BottomNavigationBar(
            elevation: 0,
            backgroundColor: ProjectColors.white,
            type: BottomNavigationBarType.fixed,
            selectedItemColor: ProjectColors.blue,
            unselectedItemColor: ProjectColors.navBarElement,
            selectedLabelStyle: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w500,
            ),
            unselectedLabelStyle: const TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w500,
            ),
            items: <BottomNavigationBarItem>[
              BottomNavigationBarItem(
                icon: SvgPicture.asset(ProjectIcons.home,
                    color: getCurrentColor(0)),
                label: 'Главный',
              ),
              BottomNavigationBarItem(
                icon: Padding(
                  padding: const EdgeInsets.all(2),
                  child: SvgPicture.asset(ProjectIcons.event,
                      color: getCurrentColor(1)),
                ),
                label: 'События',
              ),
              BottomNavigationBarItem(
                icon: SvgPicture.asset(ProjectIcons.studyPlan,
                    color: getCurrentColor(2)),
                label: 'Учебный план',
              ),
              BottomNavigationBarItem(
                icon: SvgPicture.asset(ProjectIcons.payment,
                    color: getCurrentColor(3)),
                label: 'Платежи',
              ),
            ],
            currentIndex: _selectedIndex,
            onTap: _onItemTapped,
            enableFeedback: true,
          ),
        ),
        body: BlocConsumer<NavBarCubit, NavBarState>(
          builder: (context, state) {
            if (state is NavBarCurrentState) {
              if (state.tabBarIndex > 0) {
                log("Зашло в тоб бар 0");
                return EducationScreen(initialIndex: state.tabBarIndex);
              } else if (state.tabBarIndex == -1) {
                log("Зашло в тоб бар -1");
                GetStorage().write(ProjectConsts.EDUCATION_LISTNER, -1);
                return EducationScreen(initialIndex: -1);
              } else {
                return screens[state.current];
              }
            }
            if (state is NavBarNotifState) {
              return EventScreen(initialIndex: state.initialIndex);
            }
            return screens[0];
          },
          listener: (context, state) {
            if (state is NavBarCurrentState) {
              setState(() {
                _selectedIndex = state.current;
              });
            }
            if (state is NavBarNotifState) {
              setState(() {
                _selectedIndex = 1;
              });
            }
          },
        ),
      ),
    );
  }

  Color getCurrentColor(int item) {
    return item == _selectedIndex
        ? ProjectColors.blue
        : ProjectColors.navBarElement;
  }

  void firebaseBackgroundWorker() {
    FirebaseMessaging.onMessageOpenedApp.listen((event) {
      log(event.data.toString(), name: "Data");
      if (event.data["type"] == 'edu') {
        BlocProvider.of<NavBarCubit>(context).setCurrenState(2, 0);
      }
      if (event.data["type"] == "notify") {
        BlocProvider.of<NavBarCubit>(context).setNotifyState(2);
      }
    });

    FirebaseMessaging.instance.getInitialMessage().then((event) {
      if (event != null) {
        if (event.data["type"] == 'edu') {
          BlocProvider.of<NavBarCubit>(context).setCurrenState(2, 0);
        }
        if (event.data["type"] == "notify") {
          BlocProvider.of<NavBarCubit>(context).setNotifyState(2);
        }
      }
    });
  }

  bool _isFirebaseInitialized =
      false; // <--- Добавьте это поле в класс _MainScreenState

  Future<void> initFire() async {
    if (_isFirebaseInitialized) return; // <--- Защита от двойного вызова
    _isFirebaseInitialized = true;

    FirebaseMessaging messaging = FirebaseMessaging.instance;

    // Возвращаем простой метод получения токена
    String? token = await messaging.getToken();
    log(token ?? 'Нет токена', name: "FCM_TOKEN");

    await FirebaseMessaging.instance
        .setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );

    await messaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );
    firebaseBackgroundWorker();
  }
}

class IndexController extends GetxController {
  Rx<int> index = 0.obs;
}
