import 'package:flutter/cupertino.dart';

class ScannerProvider extends ChangeNotifier{

  bool _isScan = false;
  bool _isTest = false;


  void scan([isTest = false]){
    _isTest = isTest;
    _isScan = true;
    notifyListeners();
  }

  void cancelScan(){
    _isTest = false;
    _isScan = false;
    notifyListeners();
  }

  bool isTest() => _isTest;
  bool isScan() => _isScan;



}