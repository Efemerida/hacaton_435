class TimeExcursions{

  //strelec
  static const int Id12Statge1 = 75;
  static const int Id12Statge2 = 64;
  static const int Id12Statge3 = 48;

  //krestyanin 1
  static const int Id13Statge1 = 134;
  static const int Id13Statge2 = 54;
  static const int Id13Statge3 = 49;

  //krestyanin 2
  static const int Id8Statge1 = 52; //52
  static const int Id8Statge2 = 48; //48
  static const int Id8Statge3 = 49; //49

  //dvorinin
  static const int Id9Statge1 = 94;
  static const int Id9Statge2 = 72;
  static const int Id9Statge3 = 50;

  //rujd
  static const int Id10Statge1 = 100;
  static const int Id10Statge2 = 80;

  //kupec
  static const int Id11Statge1 = 75;
  static const int Id11Statge2 = 43;
  static const int Id11Statge3 = 119;


  static getTimeLifeStage(int id, int stage){
    switch(id){
      case 12:
        switch(stage){
          case 1: return TimeExcursions.Id12Statge1;
          case 2: return TimeExcursions.Id12Statge2;
          case 3: return TimeExcursions.Id12Statge3;
        }
      case 13:
        switch(stage){
          case 1: return TimeExcursions.Id13Statge1;
          case 2: return TimeExcursions.Id13Statge2;
          case 3: return TimeExcursions.Id13Statge3;
        }
      case 8:
        switch(stage){
          case 1: return TimeExcursions.Id8Statge1;
          case 2: return TimeExcursions.Id8Statge2;
          case 3: return TimeExcursions.Id8Statge3;
        }
      case 9:
        switch(stage){
          case 1: return TimeExcursions.Id9Statge1;
          case 2: return TimeExcursions.Id9Statge2;
          case 3: return TimeExcursions.Id9Statge3;
        }
      case 10:
        switch(stage){
          case 1: return TimeExcursions.Id10Statge1;
          case 2: return TimeExcursions.Id10Statge2;
        }
      case 11:
        switch(stage){
          case 1: return TimeExcursions.Id11Statge1;
          case 2: return TimeExcursions.Id11Statge2;
          case 3: return TimeExcursions.Id11Statge3;
        }
    }
  }







}