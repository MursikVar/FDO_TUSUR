abstract class StMyApp{}

class StMyAppInit extends StMyApp{}

class StMyAppLoaded extends StMyApp{
  // final String? regLink;
  // StMyAppLoaded({this.regLink});
}

class StMyAppCrash extends StMyApp{
  final String erMessage;
  StMyAppCrash({required this.erMessage});
}

class StMyAppLoading extends StMyApp{}

class StMyAppNoAuthError extends StMyApp{}

class StMyAppNoInternetError extends StMyApp {}

class StMyAppError extends StMyApp{
  final int? error;
  final String? message;
  StMyAppError({this.error,this.message});
}
    