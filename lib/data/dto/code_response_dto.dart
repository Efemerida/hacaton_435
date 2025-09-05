import 'package:history_application/domain/entities/state_session.dart';

class CodeResponseDto {
  int serviceId;
  StateSession state;
  int id;

  CodeResponseDto(
      {required this.id, required this.state, required this.serviceId});

  factory CodeResponseDto.fromJson(Map<String, dynamic> json) {
    StateSession state = StateSession.unavailable;
    if (json['state'] != null) {
      switch (json['state']) {
        case "unavailable":
          state = StateSession.unavailable;
        case "ready":
          state = StateSession.ready;
        case "launched":
          state = StateSession.launched;
      }
    }
    return CodeResponseDto(
        id: json['id'] ?? 0, state: state, serviceId: json['serviceId'] ?? 0);
  }
}
