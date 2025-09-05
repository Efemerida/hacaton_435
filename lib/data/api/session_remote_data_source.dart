import 'dart:convert';

import 'package:history_application/data/api/http_client.dart';
import 'package:history_application/data/dto/session_dto.dart';
import 'package:history_application/data/exception/bad_response_exception.dart';
import 'package:history_application/data/exception/no_connection_exception.dart';
import 'package:history_application/di/service_locator.dart';
import 'package:http/http.dart' as http;
import 'package:logger/logger.dart';

class SessionRemoteDataSource {

  late HttpClientWithInterceptor httpClientWithInterceptor;


  SessionRemoteDataSource({required this.httpClientWithInterceptor});



  Future<SessionDto> getSessionState(String token, int sessionId) async {

    try{
      var headers = {
        'token': token
      };

      var response = await httpClientWithInterceptor.get(Uri.parse(
          'https://test.myhistory64.audio-guide.creatrix-digital.ru/api/sessions/getSessionState?session_id=$sessionId'), headers: headers);


      return SessionDto.fromJson(jsonDecode(response.body));

    } on NoConnectionException catch (_) {
      rethrow;
    }on BadResponseException catch(e){
      rethrow;
    }
  }

  Future<SessionDto> setSessionState(String sessionId, String state) async {

    try{

      var body = {"session_id": sessionId, "state": state};

      var response = await httpClientWithInterceptor.post(Uri.parse(
          'https://test.myhistory64.audio-guide.creatrix-digital.ru/api/service-sessions/setSessionState'), body: body);

      return SessionDto.fromJson(
          jsonDecode(response.body));
    }catch (_){
      rethrow;
    }
  }



  Future<String> sessionStart(String token, String stage, String excursionId) async {
    var headers = {
      'token': token
    };
    var request = http.MultipartRequest('POST', Uri.parse('https://test.myhistory64.audio-guide.creatrix-digital.ru/api/sessions/SessionStart/v2'));
    serviceLocator<Logger>().w(excursionId);
    request.fields.addAll({
      'id': excursionId,
      'stage': stage
    });

    request.headers.addAll(headers);

    http.StreamedResponse response = await request.send();
    var message = jsonDecode(await response.stream.bytesToString());

    serviceLocator<Logger>().w(message);

    if (response.statusCode == 200) {
      return 'success';
    } else {
      return message['message'];
    }
  }

  Future<bool> resetSession(String excursionId) async {

    var request = http.MultipartRequest('POST', Uri.parse('https://test.myhistory64.audio-guide.creatrix-digital.ru/api/sessions/ResetSession/v2'));
    request.fields.addAll({
      'id': excursionId,
    });


    http.StreamedResponse response = await request.send();serviceLocator<Logger>().i(jsonDecode(await response.stream.bytesToString()));

    if (response.statusCode == 200) {
      return true;
    } else {
      return false;
    }
  }


  Future<bool> sessionChangeStage(String stage, String excursionId) async {

    var request = http.MultipartRequest('POST', Uri.parse('https://test.myhistory64.audio-guide.creatrix-digital.ru/api/sessions/SessionChangeStage/v2'));

    request.fields.addAll({
      'stage': stage,
      'id': excursionId
    });
    http.StreamedResponse response = await request.send();

    if (response.statusCode == 200) {
      return true;
    } else {
      return false;
    }
  }

  Future<bool> sessionStop(String stage, String excursionId) async {

    var request = http.MultipartRequest('POST', Uri.parse('https://test.myhistory64.audio-guide.creatrix-digital.ru/api/sessions/SessionStop/v2'));
    request.fields.addAll({
      'stage': stage,
      'id': excursionId
    });


    http.StreamedResponse response = await request.send();


    if (response.statusCode == 200) {
      return true;
    } else {
      return false;
    }
  }
}
