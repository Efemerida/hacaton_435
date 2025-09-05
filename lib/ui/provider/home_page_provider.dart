import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class HomePageProvider with ChangeNotifier {
  bool show = false;

  void setSkeleton(){
    show = false;
    notifyListeners();
  }

  void setNBar(){
    show = true;
    notifyListeners();
  }



} 