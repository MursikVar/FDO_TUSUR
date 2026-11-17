import 'package:tusur_fdo/models/dashboard_model.dart';

abstract class DashboarScreenState{}


class DashboardScreenLoadingState extends DashboarScreenState{}

class DashboardScreenLoadedState extends DashboarScreenState{
  late DashboardModel model;
  DashboardScreenLoadedState({required this.model});
}

class DashboardScreenErrorState extends DashboarScreenState{
}