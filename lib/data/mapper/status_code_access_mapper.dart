import 'package:history_application/domain/entities/status_code_access.dart';

class StatusCodeAccessMapper{


  static StatusCodeAccess mapToStatusCode(String initCode){
    switch (initCode){
      case 'success': return StatusCodeAccess.success;
      case 'Validation Error': return StatusCodeAccess.error;
      case 'expired': return StatusCodeAccess.expired;
      default: return StatusCodeAccess.error;
    }
  }

}