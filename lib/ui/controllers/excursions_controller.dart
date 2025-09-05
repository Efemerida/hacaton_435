import 'package:history_application/domain/entities/excursion.dart';
import 'package:history_application/domain/usecase/services_use_case.dart';

class ServicesController {
  final ServicesUseCase servicesUseCase;

  ServicesController({required this.servicesUseCase});

  Future<List<Excursion>> getAllExcursion() async {
    try {
      return await servicesUseCase.getAllExcursion();
    }catch(_){
      rethrow;
    }
  }
}
