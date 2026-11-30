import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tusur_fdo/global_utils/nav_bar_cubit/nav_bar_state.dart';

///Кубить для контроля навигационного бара.
class NavBarCubit extends Cubit<NavBarState> {
  NavBarCubit() : super(NavBarCurrentState(current: 0, tabBarIndex: 0));

  ///Метод который позволяет присвоить нав бару новый индекс.
  Future<void> setCurrenState(int index, int tabBarIndex) async {
    emit(NavBarCurrentState(current: index, tabBarIndex: tabBarIndex));
  }

  ///Метод который переключает экран на уведомления
  Future<void> setNotifyState(int initialState) async {
    emit(NavBarNotifState(initialIndex: initialState));
  }
}
