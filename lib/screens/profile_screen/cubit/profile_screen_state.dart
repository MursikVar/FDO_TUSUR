import 'package:tusur_fdo/models/profile_model.dart';

abstract class ProfileScreenState {}

class ProfileScreenInitState extends ProfileScreenState {

}

class ProfileScreenLoadingState extends ProfileScreenState {

}

class ProfileScreenLoadedState extends ProfileScreenState {
  final String photo;
  ProfileScreenLoadedState({required this.photo});
}

class ProfileScreenErrorState extends ProfileScreenState {
  final String errMessage;
  ProfileScreenErrorState({required this.errMessage});
}
