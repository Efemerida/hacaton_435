import 'dart:math';

import 'package:history_application/di/service_locator.dart';
import 'package:logger/logger.dart';

class AccessCodeRemoteDataSourceMock{


  Duration timeLifeCode = const Duration(minutes: 1);
  String _currentCode = '';

  AccessCodeRemoteDataSourceMock(){
    _rand();
  }

  void _rand() async{
    while(true){
      await setCode();
    }
  }

  Future<void> setCode() async{
    var rng = Random();
    _currentCode = rng.nextInt(100).toString();
    await Future.delayed(const Duration(minutes: 3));
  }


  Future<bool> checkAccessCode(String code) async {
    if (code == _currentCode) {
      return Future.value(true);
    }
    return false;
  }



}