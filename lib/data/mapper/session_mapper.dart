import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:history_application/data/dto/session_dto.dart';
import 'package:history_application/domain/entities/session.dart';
import 'package:history_application/domain/entities/state_session.dart';
import 'package:history_application/domain/usecase/user_use_case.dart';
import 'package:history_application/resources/colors.dart';

class SessionMapper {


  Session mapToSession(SessionDto dto) {

    StateSession state = StateSession.unavailable;
      Color color = Colors.black;
      String icon = "";


      switch (dto.state) {
        case "unavailable":
          state = StateSession.unavailable;
          color = AppColor.buttonUnavailable;
          icon = "assets/icons/pause.svg";
        case "ready":
          state = StateSession.ready;
          color = Colors.blue;
          icon = "assets/icons/play.svg";

        case "launched":
          state = StateSession.launched;
          color = const Color.fromRGBO(255, 178, 122, 1);
          icon = "assets/icons/pause.svg";
      }
    if(dto.client != "" && dto.client!=UserUseCase.token){
      state = StateSession.unavailable;
      color = const Color.fromRGBO(255, 178, 122, 1);
      icon = "";
    }
      return Session(
        state: state,
        stage: dto.stage==0?1:dto.stage,
        client: dto.client,
        completeStatus: dto.completeStatus,
        color: color,
        icon: SvgPicture.asset(icon)
      );

  }

}