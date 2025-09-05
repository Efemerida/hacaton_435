import 'package:history_application/domain/entities/session.dart';

abstract interface class SessionRepository{

  Future<Session> getStateSession(String token, int sessionId);

  Future<String> sessionStart(String token, int stage, int excursionId);

  Future<bool> sessionChangeStage(int stage, int excursionId);

  Future<bool> sessionStop(int stage, int excursionId);

  Future<bool> resetSession(int excursionId);

}