import 'package:history_application/data/dto/code_response_dto.dart';
import 'package:history_application/domain/entities/state_session.dart';




 class CodeRemoteDataSourceMock {

   Future<CodeResponseDto?> activateCode(String token, String code) async {
     await Future.delayed(const Duration(seconds: 2));

     if (code == "7hE1FK7YCXkf") {
       return CodeResponseDto(
           id: 0, state: StateSession.unavailable, serviceId: 0);
     }

     return null;
   }

 }

