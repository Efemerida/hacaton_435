import 'package:history_application/data/dto/code_response_dto.dart';
import 'package:history_application/domain/repositories/code_repository.dart';
import 'package:history_application/domain/usecase/user_use_case.dart';

class CodeUseCase{

  late CodeRepository codeRepository;


  CodeUseCase({required this.codeRepository});

  Future<CodeResponseDto?> activateCode(String code) async {

    return await codeRepository.activateCode(UserUseCase.token.toString(), code);

  }


}