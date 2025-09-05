import 'package:history_application/data/api/http_client.dart';
import 'package:history_application/data/dto/excursion_dto.dart';
import 'dart:convert';

import 'package:history_application/di/service_locator.dart';
import 'package:logger/logger.dart';


class ServicesRemoteDataSource {

  late HttpClientWithInterceptor httpClientWithInterceptor;

  ServicesRemoteDataSource({required this.httpClientWithInterceptor});

  Future<List<ExcursionDto>> getAllServices() async {
    List<ExcursionDto> list = [];
    try {
      list = [
        ExcursionDto(id: 1,
            sortId: 1,
            title: 'На берегу волги',
            description: 'Насладитесь живописными видами и спокойствием набережной Волги, открывая для себя природные и исторические красоты города.',
            mainImage: 'assets/images/mock_headers/volga.jpg',
            mapImage: '',
            audios: [],
            stages: '',
            createAt: DateTime.now(),
            updatedAt: DateTime.now(),
            marks: []),
        ExcursionDto(id: 2,
            sortId: 2,
            title: 'Тайны старого города',
            description: 'Пройдите по старинным улочкам, где каждая постройка хранит свои секреты и истории, связанные с выдающимися личностями Саратова.',
            mainImage: 'assets/images/mock_headers/secrets.jpg',
            mapImage: '',
            audios: [],
            stages: '',
            createAt: DateTime.now(),
            updatedAt: DateTime.now(),
            marks: []),
        ExcursionDto(id: 3,
            sortId: 3,
            title: 'Саратов — город науки и искусства',
            description: 'Узнайте о значении образования и культурного наследия, посещая ключевые учреждения, которые формируют интеллектуальный облик города.',
            mainImage: 'assets/images/mock_headers/vuz.jpg',
            mapImage: '',
            audios: [],
            stages: '',
            createAt: DateTime.now(),
            updatedAt: DateTime.now(),
            marks: []),
        ExcursionDto(id: 4,
            sortId: 4,
            title: 'Природа и экология Саратова',
            description: 'Откройте для себя уникальные природные уголки и экосистемы, наслаждаясь красотой природы и её многообразием в окрестностях Саратова.',
            mainImage: 'assets/images/mock_headers/natural.jpg',
            mapImage: '',
            audios: [],
            stages: '',
            createAt: DateTime.now(),
            updatedAt: DateTime.now(),
            marks: [])
      ];
    } catch (_) {
      rethrow;
    }
    return list;
  }


}
