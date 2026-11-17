import 'package:tusur_fdo/models/event_model.dart';

abstract class EventScreenState{}

class EventScreenLoadingState extends EventScreenState {}

class EventScreenLoadedState extends EventScreenState {
  EventModel model;
  String urlNews;
  EventScreenLoadedState({required this.model, required this.urlNews});
}

class EventScreenErrorState extends EventScreenState {}

class EventScreenNoInternetState extends EventScreenState {}

class EventScreenNoAuthState extends EventScreenState {}