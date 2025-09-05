import 'package:history_application/data/api/mock/code_remote_data_source_mock.dart';
import 'package:history_application/data/dto/code_response_dto.dart';
import 'package:history_application/domain/repositories/code_repository.dart';

class CodeRepositoryImpl implements CodeRepository{

  late CodeRemoteDataSourceMock codeRemoteDataSourceMock;


  CodeRepositoryImpl({required this.codeRemoteDataSourceMock});

  @override
  Future<CodeResponseDto?> activateCode(String token,String code) async {
    return await codeRemoteDataSourceMock.activateCode(token, code);
  }




}