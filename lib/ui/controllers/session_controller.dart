import 'package:history_application/domain/entities/session.dart';
import 'package:history_application/domain/usecase/session_use_case.dart';

class SessionController{

  late SessionUseCase sessionUseCase;

  SessionController({required this.sessionUseCase});

  Future<Session> getSessionState(int sessionId) async {
    try{return await sessionUseCase.getSessionState(sessionId);
    }catch(_){
      rethrow;
    }
  }

  Future<String> sessionStart(int stage, int excursionId) async {
    return await sessionUseCase.sessionStart(stage, excursionId);
  }

  Future<bool> sessionStop(int stage, int excursionId) async {
    return await sessionUseCase.sessionStop(stage, excursionId);
  }

  Future<bool> sessionChangeState(int stage, int excursionId) async {
    return await sessionUseCase.sessionChangeStage(stage, excursionId);
  }
}