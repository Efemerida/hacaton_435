import 'package:history_application/domain/entities/status_code_access.dart';

abstract interface class AccessRepository{

  Future<StatusCodeAccess> checkAccessCode(String code);
}