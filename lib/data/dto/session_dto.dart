class SessionDto {
  final String state;
  final int stage;
  final String client;
  final String completeStatus;

  SessionDto(
      {required this.state,
      required this.stage,
      required this.client,
      required this.completeStatus});

  factory SessionDto.fromJson(Map<String, dynamic> json) {
    return SessionDto(
      state: json['state'] ?? "",
      stage: json['stage']==null?1:int.parse(json['stage'].toString().replaceAll("\"", "")),
      client: json['client'] ?? "",
      completeStatus: json['completeStatus'] ?? "",
    );
  }

  @override
  String toString() {
    return 'ExcursionData(state: $state, stage: $stage, client: $client, completeStatus: $completeStatus)';
  }
}
