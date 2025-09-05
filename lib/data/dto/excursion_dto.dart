import 'package:history_application/data/dto/audio_dto.dart';
import 'package:history_application/data/dto/mark_dto.dart';


class ExcursionDto{
  final int? id;
  final int sortId;
  final String? title;
  final String? description;
  final String? mainImage;
  final String? mapImage;
  final List<AudioDto> audios;
  final String? stages;
  final DateTime? createAt;
  final DateTime? updatedAt;
  final List<MarkDto> marks;


  ExcursionDto({
    required this.id,
    required this.sortId,
    required this.title,
    required this.description,
    required this.mainImage,
    required this.mapImage,
    required this.audios,
    required this.stages,
    required this.createAt,
    required this.updatedAt,
    required this.marks});

  factory ExcursionDto.fromJson(Map<String, dynamic> jsonDocument) {

    List<dynamic> jsonAudios = jsonDocument['audios'];

    List<AudioDto> audios = jsonAudios.map((json) {
      return AudioDto.fromJson(json);
    }).toList();

    List<dynamic> jsonMarks = jsonDocument['marks'];
    List<MarkDto> marks = jsonMarks.map((json) {
      return MarkDto.fromJson(json);
    }).toList();

    return ExcursionDto(
      id: jsonDocument['id'],
      sortId: jsonDocument['sort_id']??2000,
      title: jsonDocument['title'],
      description: jsonDocument['description'],
      mainImage : jsonDocument['main_image'],
      mapImage : jsonDocument ['map_image'],
      stages: jsonDocument['stages'],
      audios: audios,
      marks: marks,
      createAt: jsonDocument['created_at'] != null
          ? DateTime.parse(jsonDocument['created_at'])
          :null,
      updatedAt: jsonDocument['updated_at'] != null
          ? DateTime.parse(jsonDocument['updated_at'])
          :null,
    );
  }

  @override
  String toString() {
    return 'ExcursionDto{id: $id, sortId:$sortId, title: $title, description: $description, mainImage: $mainImage, mapImage: $mapImage, audios: $audios, stages: $stages, createAt: $createAt, updatedAt: $updatedAt, marks: $marks}';
  }
}
