import 'package:history_application/di/service_locator.dart';
import 'package:history_application/domain/entities/excursion.dart';
import 'package:history_application/domain/repositories/services_repository.dart';

class ServicesUseCase{

  late ServicesRepository servicesRepository;

  Future<List<Excursion>> getAllExcursion() async {

    servicesRepository = serviceLocator<ServicesRepository>();
    try{
      List<Excursion> excursions = await servicesRepository.getAllServices();
      return excursions;
    }catch(_){
      rethrow;
    }

  }


}