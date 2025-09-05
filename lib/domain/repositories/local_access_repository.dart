import 'package:history_application/domain/entities/access_code.dart';

abstract interface class LocalAccessRepository{


  Future<AccessCode?> getAccessCode();
  Future<void> setAccessCode(AccessCode accessCode);
  Future<void> resetCode();


}