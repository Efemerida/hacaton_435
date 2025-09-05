import 'package:flutter/foundation.dart';

class ExpandedProvider extends ChangeNotifier{

  final _isExpanded = {"description":false, "map":false};


  bool getMap() => _isExpanded["map"]!;
  bool getDescription() => _isExpanded["description"]!;


  void explainMap(){
    // if(_isExpanded["description"]!) _isExpanded["description"] = false;
    _isExpanded["map"] = !_isExpanded["map"]!;
    notifyListeners();
  }

  void explainDescription(){
    // if(_isExpanded["map"]!) _isExpanded["map"] = false;
    _isExpanded["description"] = !_isExpanded["description"]!;
    notifyListeners();
  }


}