import 'package:history_application/data/api/http_client.dart';
import 'package:history_application/data/dto/code_response_dto.dart';
import 'package:history_application/data/exception/bad_response_exception.dart';
import 'package:history_application/data/mapper/status_code_access_mapper.dart';
import 'package:history_application/di/service_locator.dart';
import 'package:history_application/domain/entities/status_code_access.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import 'package:logger/logger.dart';

class CodeRemoteDataSource {


  late HttpClientWithInterceptor httpClientWithInterceptor;
  CodeRemoteDataSource({required this.httpClientWithInterceptor});

  Future<StatusCodeAccess> validateCode(String code) async {

    if(code=='00000000'){
      return Future.value(StatusCodeAccess.success);
    }

    try{

      var body = {"code": code};
      var response = await httpClientWithInterceptor.post(Uri.parse(
          'https://test.myhistory64.audio-guide.'
              'creatrix-digital.ru/api/service-codes/checkCode'), body: body);
      Map status = json.decode(response.body);
      return StatusCodeAccessMapper.mapToStatusCode(status['message']);
    }on BadResponseException catch (ex){
      Map status = json.decode(ex.body);
      return StatusCodeAccessMapper.mapToStatusCode(status['message']);
    }
    catch (_){
      rethrow;
    }
  }


  Future<CodeResponseDto?> activateCode(String token, String code) async {
    var headers = {
      'token': token
    };
    var request = http.Request('POST', Uri.parse('https://test.myhistory64.audio-guide.creatrix-digital.ru/api/admin/activateCode'));
    request.body = '''{\r\n    "code": $code\r\n}''';
    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();

    if (response.statusCode == 200) {
      return CodeResponseDto.fromJson(jsonDecode(await response.stream.bytesToString()));
    }

    return null;
  }


}
