
import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:history_application/di/service_locator.dart';
import 'package:history_application/domain/entities/excursion.dart';
import 'package:history_application/domain/usecase/session_use_case.dart';
import 'package:logger/logger.dart';

class GlobalStateProvider extends ChangeNotifier{

  Timer? _timer;
  final Duration _timeoutDuration = const Duration(minutes: 20);

  Timer? stagePlayTimer;
  Duration? durationStagePlay;
  int timeCurrentStage = 0;
  VoidCallback? callbackStage;
  Stopwatch stageStopWatch = Stopwatch();
  final int bufferTimeChangeStage = 0;

  final SessionUseCase _sessionUseCase;
  Excursion? currentExcursion;

  GlobalStateProvider(this._sessionUseCase);


  bool isExcursionActive(Excursion excursion){
    return currentExcursion!=null && currentExcursion!.id ==excursion.id;
  }

  void startPlayStage(int durationPlay, VoidCallback callBack){
    timeCurrentStage = durationPlay + bufferTimeChangeStage;
    stageStopWatch.start();
    callbackStage = callBack;
    stagePlayTimer = Timer(Duration(seconds: durationPlay + bufferTimeChangeStage), callBack);
  }

  void pausePlayStage(){
    if(stagePlayTimer!=null){
      stagePlayTimer!.cancel();
      stageStopWatch.stop();
    }
  }

  void resumePlayStage(){
    stagePlayTimer = Timer(Duration(seconds:  timeCurrentStage - stageStopWatch.elapsed.inSeconds), callbackStage!);
    stageStopWatch.start();

  }

  bool isActivePlayStage(){
    return stagePlayTimer!=null;
  }

  void resetPlayStage(){
    stagePlayTimer?.cancel();
    stagePlayTimer = null;
    callbackStage = null;
    timeCurrentStage = 0;
    stageStopWatch.reset();
  }

  void setCurrentExcursion(Excursion excursion){
    if(currentExcursion!=null) resetExcursion();
    currentExcursion = excursion;
    startTimer();
    notifyListeners();
  }




  void resetExcursion(){
    serviceLocator<Logger>().w('${currentExcursion!.isUnavailable}\n'
        '${currentExcursion!.isTestExcursion}');

    resetPlayStage();
    if(!currentExcursion!.isTestExcursion && !currentExcursion!.isUnavailable) _sessionUseCase.resetSession(currentExcursion!.id);
    currentExcursion = null;
    notifyListeners();
  }

  void startTimer(){
    _timer = Timer(_timeoutDuration, (){
      resetExcursion();
    });
  }

  void resetTimer(){
    _timer!.cancel();
    startTimer();
  }





}