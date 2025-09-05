import 'dart:async';
import 'dart:convert';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:history_application/data/exception/bad_response_exception.dart';
import 'package:history_application/data/exception/no_connection_exception.dart';
import 'package:history_application/di/service_locator.dart';
import 'package:http/http.dart' as http;
import 'package:logger/logger.dart';

class HttpClientWithInterceptor {
  final Duration delayDuration;

  HttpClientWithInterceptor({this.delayDuration = const Duration(seconds: 0)});

  Future<http.Response> get(Uri url, {Map<String, String>? headers}) {
    return _sendWithRetry(() => http.get(url, headers: headers));
  }

  Future<http.Response> post(Uri url,
      {Map<String, String>? headers, Object? body, Encoding? encoding}) {
    return _sendWithRetry(
            () => http.post(url, headers: headers, body: body, encoding: encoding)
                .onError((e,es){
                  return Future.value(null);
                }));
  }

  Future<http.Response> _sendWithRetry(
      Future<http.Response> Function() request) async {
    var connectivityResult = await Connectivity().checkConnectivity();
    if (connectivityResult.contains(ConnectivityResult.none)) {
      throw NoConnectionException();
    }
    http.Response response = await request();
    if(response.statusCode!=200){
      throw BadResponseException(body: response.body);
    }
    return response;
  }
}
