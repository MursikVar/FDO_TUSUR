class PushST{
  PushST._();

  static PushST instance = PushST._();

  static bool? isPush;

  void setPush(bool arg){
    isPush = arg;
  }

  bool? get push => isPush;

}