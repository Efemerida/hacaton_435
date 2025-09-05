import 'package:history_application/data/dto/code_response_dto.dart';
import 'package:history_application/domain/usecase/code_use_case.dart';

class CodeController{

  late CodeUseCase codeUseCase;


  CodeController({required this.codeUseCase});

  Future<CodeResponseDto?> activateCode(String code) async {

    return await codeUseCase.activateCode(code);

  }


}