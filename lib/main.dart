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
  
  try {
    // Инициализация Firebase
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

    // Инициализация API
    await Api.init(
      urls: ["https://mobile.study.tusur.ru"],
      globalTestMode: true,
    );

    // Запуск приложения
    runApp(const MyAppProvider());
    
  } catch (e, stackTrace) {
    // Если произошла ошибка, мы её увидим на экране телефона!
    log("КРИТИЧЕСКАЯ ОШИБКА ЗАПУСКА: $e", error: e, stackTrace: stackTrace);
    
    runApp(
      MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Scaffold(
          backgroundColor: Colors.white,
          body: Center(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Text(
                "Произошла ошибка при запуске:\n\n$e",
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.red, fontSize: 16),
              ),
            ),
          ),
        ),
      ),
    );
  }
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
      const PaymentScreen(),
    ];
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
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
                return const EducationScreen(initialIndex: -1);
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

  bool _isFirebaseInitialized = false;

  Future<void> initFire() async {
    if (_isFirebaseInitialized) return;
    _isFirebaseInitialized = true;

    FirebaseMessaging messaging = FirebaseMessaging.instance;

    try {
      // Добавляем таймаут, чтобы iOS не зависал, если APNs еще не готов
      String? token = await messaging.getToken().timeout(const Duration(seconds: 5));
      log(token ?? 'Нет токена', name: "FCM_TOKEN");
    } catch (e) {
      log('Ошибка получения FCM токена на iOS: $e', name: "FCM_ERROR");
      // Приложение продолжает работать даже без токена
    }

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