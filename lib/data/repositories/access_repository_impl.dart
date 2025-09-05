import 'package:history_application/data/api/code_remote_data_source.dart';
import 'package:history_application/domain/entities/status_code_access.dart';
import 'package:history_application/domain/repositories/access_repository.dart';

class AccessRepositoryImpl implements AccessRepository{

  late CodeRemoteDataSource codeRemoteDataSource;

  AccessRepositoryImpl({required this.codeRemoteDataSource});



  @override
  Future<StatusCodeAccess> checkAccessCode(String code) async {
    try{
      return await codeRemoteDataSource.validateCode(code);
    }catch(_){
      rethrow;
    }
  }





}