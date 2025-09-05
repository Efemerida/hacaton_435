import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:history_application/domain/entities/state_session.dart';

class Session {
  late final StateSession state;
  final int stage;
  final String client;
  final String completeStatus;
  Color? color;
  Widget? icon;

  Session(
      {required this.state,
        required this.stage,
        required this.client,
        required this.completeStatus,
        this.color,
        this.icon});

  @override
  String toString() {
    return 'Session{state: $state, stage: $stage, client: $client, completeStatus: $completeStatus, color: $color, icon: $icon}';
  }
}
