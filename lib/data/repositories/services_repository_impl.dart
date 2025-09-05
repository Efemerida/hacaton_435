import 'package:history_application/data/api/services_remote_data_source.dart';
import 'package:history_application/data/dto/excursion_dto.dart';
import 'package:history_application/data/mapper/excursion_mapper.dart';
import 'package:history_application/domain/entities/excursion.dart';
import 'package:history_application/domain/repositories/services_repository.dart';


class ServicesRepositoryImpl implements ServicesRepository{

  late ServicesRemoteDataSource servicesRemoteDataSource;
  late ExcursionMapper excursionMapper;


  ServicesRepositoryImpl({required this.servicesRemoteDataSource, required this.excursionMapper});

  @override
  Future<List<Excursion>> getAllServices() async{
    try{
      List<ExcursionDto> list = await servicesRemoteDataSource.getAllServices();
      return list.map( (dto) => excursionMapper.mapToExcursion(dto)).toList();

    }catch(_){
      rethrow;
    }
  }

}