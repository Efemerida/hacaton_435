import 'package:history_application/domain/entities/excursion.dart';

abstract interface class ServicesRepository{

  Future<List<Excursion>> getAllServices();

}