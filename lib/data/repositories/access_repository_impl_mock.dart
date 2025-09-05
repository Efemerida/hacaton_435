import 'package:history_application/data/api/mock/access_code_remote_data_source_mock.dart';
import 'package:history_application/domain/entities/status_code_access.dart';
import 'package:history_application/domain/repositories/access_repository.dart';

class AccessRepositoryImplMock implements AccessRepository{

  late AccessCodeRemoteDataSourceMock accessCodeRemoteDataSourceMock;

  AccessRepositoryImplMock({required this.accessCodeRemoteDataSourceMock});



  @override
  Future<StatusCodeAccess> checkAccessCode(String code) async {
 //   try{
 //     return await accessCodeRemoteDataSourceMock.checkAccessCode(code);
 //   }catch(_){
 //     return false;
 //   }
    return StatusCodeAccess.error;
  }





}