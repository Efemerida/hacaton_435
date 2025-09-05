class AccessCode{

  DateTime timeActivate;
  String code;

  AccessCode({required this.code, required this.timeActivate});

  @override
  String toString() {
    return 'AccessCode{timeActivate: $timeActivate, code: $code}';
  }


}