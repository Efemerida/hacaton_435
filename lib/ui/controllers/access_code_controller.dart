import 'package:history_application/domain/entities/status_code_access.dart';
import 'package:history_application/domain/usecase/access_code_use_case.dart';

class AccessCodeController{

  late AccessCodeUseCase accessCodeUseCase;

  AccessCodeController({required this.accessCodeUseCase});


  Future<StatusCodeAccess> checkAccessCode(String code){
    return accessCodeUseCase.checkAccessCode(code);
  }

  Future<bool> checkLocalAccessCode(){
    return accessCodeUseCase.checkLocalAccessCode();
  }




}