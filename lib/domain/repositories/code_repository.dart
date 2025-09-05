import 'package:history_application/data/dto/code_response_dto.dart';

abstract interface class CodeRepository{
  Future<CodeResponseDto?> activateCode(String token,String code);
}