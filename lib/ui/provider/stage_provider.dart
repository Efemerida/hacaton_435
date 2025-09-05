import 'package:flutter/cupertino.dart';

class StageProvider with ChangeNotifier {
  int _currentStage = 1;
  bool _isPlaying = false;


  int get currentStage => _currentStage;
  bool get isPlaying => _isPlaying;


  void changeStage(int stage){
   _currentStage = stage;
    notifyListeners();
  }

  void togglePlay() {
    _isPlaying = !_isPlaying;
    notifyListeners();
  }


}