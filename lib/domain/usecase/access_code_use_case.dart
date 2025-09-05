import 'package:history_application/di/service_locator.dart';
import 'package:history_application/domain/entities/access_code.dart';
import 'package:history_application/domain/entities/status_code_access.dart';
import 'package:history_application/domain/repositories/access_repository.dart';
import 'package:history_application/domain/repositories/local_access_repository.dart';
import 'package:logger/logger.dart';

class AccessCodeUseCase{

  late AccessRepository accessRepository;
  late LocalAccessRepository localAccessRepository;

  AccessCodeUseCase({
    required this.accessRepository,
    required this.localAccessRepository
  });

  Future<StatusCodeAccess> checkAccessCode(String code) async {

    StatusCodeAccess isCorrect = await accessRepository.checkAccessCode(code);
    if(isCorrect == StatusCodeAccess.success){
      await localAccessRepository.setAccessCode(
          AccessCode(code: code, timeActivate: DateTime.now()));
    }
    return isCorrect;
  }

  Future<bool> checkLocalAccessCodeWithTime() async{
    var code = await localAccessRepository.getAccessCode();
    if(code == null) return false;
    if(DateTime.now().difference(code.timeActivate).inMinutes>1) {
     await localAccessRepository.resetCode();
      return false;
    }
      return true;
    }

  Future<bool> checkLocalAccessCode() async{
    var code = await localAccessRepository.getAccessCode();
    if(code == null) return false;
    if(code.code == '00000000'){
      return await checkLocalAccessCodeWithTime();
    }
    var isCorrect = await accessRepository.checkAccessCode(code.code);
    if(isCorrect == StatusCodeAccess.success){
      return true;
    }
      await localAccessRepository.resetCode();
    return false;
  }


}