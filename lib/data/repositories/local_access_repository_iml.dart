import 'package:history_application/domain/entities/access_code.dart';
import 'package:history_application/domain/repositories/local_access_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LocalAccessRepositoryImpl implements LocalAccessRepository{

  final String _keyTime = 'timeCode';
  final String _keyCode = 'code';


  @override
  Future<void> resetCode() async{
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  await prefs.remove(_keyTime);
  await prefs.remove(_keyCode);
}

  @override
  Future<AccessCode?> getAccessCode() async{
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    String? time = prefs.getString(_keyTime);
    String? code = prefs.getString(_keyCode);
    if(time==null || code==null) return null;
    return AccessCode(code: code, timeActivate: DateTime.parse(time));
  }

  @override
  Future<void> setAccessCode(AccessCode accessCode) async{
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(_keyTime, accessCode.timeActivate.toIso8601String());
    await prefs.setString(_keyCode, accessCode.code);
  }
  
}