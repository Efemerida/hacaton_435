import 'package:history_application/data/api/http_client.dart';
import 'package:history_application/data/exception/bad_response_exception.dart';
import 'package:history_application/di/service_locator.dart';
import 'dart:convert';

import 'package:logger/logger.dart';

class UserRemoteDataSource {

  late HttpClientWithInterceptor httpClientWithInterceptor;

  UserRemoteDataSource({required this.httpClientWithInterceptor});



  Future<String> createUser(String email, String password) async {
    final response = await httpClientWithInterceptor.post(
      Uri.parse(
          'https://test.myhistory64.audio-guide.creatrix-digital.ru/api/auth/create'),
      body: {'email': email, 'password': password},
    );

    return jsonDecode(response.body)['token'];
  }

  Future<String> loginUser(String email, String password) async {

    String token = "";

    try {
      final response = await httpClientWithInterceptor.post(
        Uri.parse(
            'https://test.myhistory64.audio-guide.creatrix-digital.ru/api/auth/login'),
        body: {'email': email, 'password': password},
      );
      token = jsonDecode(response.body)['token'];
    }on BadResponseException catch(_) {
        token = await createUser(email, password);
      }
    return token;
  }
  }
