abstract class NavBarState {}

class NavBarCurrentState extends NavBarState {
  late int current;
  late int tabBarIndex;
  NavBarCurrentState({required this.current, required this.tabBarIndex});
}

class NavBarNotifState extends NavBarState {
  late int initialIndex;
  NavBarNotifState({required this.initialIndex});
}
