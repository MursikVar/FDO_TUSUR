import 'package:tusur_fdo/global_utils/nav_bar_cubit/nav_bar_cubit.dart';
import 'package:tusur_fdo/screens/dashboard_screen/cubit/bottom_sheet_cubit/bottom_sheet_widget_cubit.dart';
import 'package:tusur_fdo/screens/dashboard_screen/cubit/dashboard_screen_cubit.dart';
import 'package:tusur_fdo/screens/education_screen/cubit/education_screen_cubit.dart';
import 'package:tusur_fdo/screens/event_screen/cubit/event_screen_cubit.dart';
import 'package:tusur_fdo/screens/paymnet_screen/cubit/payment_screen_cubit.dart';

class CubitST {
  CubitST._();

  static CubitST instance = CubitST._();

  static EventScreenCubit? _eventScreenCubit;

  static DashboardScreenCubit? _dashboardScreenCubit;

  static EducationScreenCubit? _educationScreenCubit;

  static PaymentScreenCubit? _paymentScreenCubit;

  static BottomSheetWidgetCubit? _bottomSheetWidgetCubit;

  static NavBarCubit? _navBarCubit;

  BottomSheetWidgetCubit get bottomSheetWidgetCubit {
    _bottomSheetWidgetCubit ??= BottomSheetWidgetCubit();
    return _bottomSheetWidgetCubit!;
  }

  EventScreenCubit get event {
    _eventScreenCubit ??= EventScreenCubit();
    return _eventScreenCubit!;
  }

  EducationScreenCubit get education {
    _educationScreenCubit ??= EducationScreenCubit();
    return _educationScreenCubit!;
  }

  DashboardScreenCubit get dashBoard {
    _dashboardScreenCubit ??= DashboardScreenCubit();
    return _dashboardScreenCubit!;
  }

  PaymentScreenCubit get payment {
    _paymentScreenCubit ??= PaymentScreenCubit();
    return _paymentScreenCubit!;
  }

  NavBarCubit get navBarCubit {
    _navBarCubit ??= NavBarCubit();
    return _navBarCubit!;
  }

  ///Метод по отчистке кубитов
  void clearCubits() {
    _paymentScreenCubit = null;
    _navBarCubit = null;
    _bottomSheetWidgetCubit = null;
    _eventScreenCubit = null;
    _educationScreenCubit = null;
    _dashboardScreenCubit = null;
  }
}
