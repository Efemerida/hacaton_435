import 'package:history_application/data/api/session_remote_data_source.dart';
import 'package:history_application/data/mapper/session_mapper.dart';
import 'package:history_application/domain/entities/session.dart';
import 'package:history_application/domain/repositories/session_repository.dart';

class SessionRepositoryImpl implements SessionRepository {
  late SessionMapper sessionMapper;
  late SessionRemoteDataSource sessionRemoteDataSource;

  SessionRepositoryImpl(
      {required this.sessionMapper, required this.sessionRemoteDataSource});

  @override
  Future<Session> getStateSession(String token, int sessionId) async {
   try{
     return await sessionRemoteDataSource.getSessionState(token, sessionId).then((dto) => sessionMapper.mapToSession(dto));
   }catch(_){
     rethrow;
   }
  }

  @override
  Future<bool> sessionChangeStage(int stage, int excursionId) async{
    try {return await sessionRemoteDataSource
        .sessionChangeStage(stage.toString(), excursionId.toString());
    }catch(_){
      rethrow;
    }
  }

  @override
  Future<String> sessionStart(String token, int stage, int excursionId) async{
    try{ return await sessionRemoteDataSource
        .sessionStart(token, stage.toString(), excursionId.toString());
    }catch(_){
      rethrow;
    }
  }

  @override
  Future<bool> sessionStop(int stage, int excursionId) async{
    try{ return await sessionRemoteDataSource.sessionStop(stage.toString(), excursionId.toString());
    }catch(_){
      rethrow;
    }
  }

  @override
  Future<bool> resetSession(int excursionId) async{
    try{ return await sessionRemoteDataSource.resetSession(excursionId.toString());
    }catch(_){
      rethrow;
    }
  }

}
