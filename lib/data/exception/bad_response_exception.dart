class BadResponseException implements Exception{
  String body;
  BadResponseException({this.body = ''});
}