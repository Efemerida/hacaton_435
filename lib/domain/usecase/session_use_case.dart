import 'package:history_application/di/service_locator.dart';
import 'package:history_application/domain/entities/session.dart';
import 'package:history_application/domain/repositories/session_repository.dart';
import 'package:history_application/domain/usecase/user_use_case.dart';
import 'package:logger/logger.dart';

class SessionUseCase{

  late SessionRepository sessionRepository;
  late UserUseCase userUseCase;

  SessionUseCase({required this.sessionRepository, required this.userUseCase});

  Future<Session> getSessionState(int sessionId) async {
    try{return await sessionRepository.getStateSession(UserUseCase.token.toString(), sessionId);
    }catch(_){
      rethrow;
    }
  }

  Future<String> sessionStart(int stage, int excursionId) async {



    try{
      if(UserUseCase.token==null){
        await userUseCase.loginUser();
      }

      return await sessionRepository.sessionStart(UserUseCase.token.toString(), stage, excursionId);
    }catch(_){
      rethrow;
    }
  }

  Future<bool> sessionStop(int stage, int excursionId) async {
    try{return await sessionRepository.sessionStop(stage, excursionId);
    }catch(_){
      rethrow;
    }
  }

  Future<bool> resetSession(int excursionId) async{
    try{
      return await sessionRepository.resetSession( excursionId);
    }catch(_){
      rethrow;
    }
  }

  Future<bool> sessionChangeStage(int stage, int excursionId) async {
    try{return await sessionRepository.sessionChangeStage(stage, excursionId);
    }catch(_){
      rethrow;
    }
  }
}