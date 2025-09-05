import 'package:flutter/material.dart';
import 'package:history_application/data/dto/excursion_dto.dart';
import 'package:history_application/domain/entities/excursion.dart';

class ExcursionMapper {
  Excursion mapToExcursion(ExcursionDto dto) {
    return Excursion(
        id: dto.id!,
        sortId: dto.sortId,
        title: dto.title!,
        description: dto.description ?? "",
        date: dto.createAt ?? DateTime.now(),
        image: Image.asset(
          dto.mainImage!,
          height: 380,
          width: 400,
          fit: BoxFit.cover,
        ),
        mapImage: dto.mapImage != null
            ? Image.network(
                dto.mapImage!,
                height: 480,
                width: 400,
                fit: BoxFit.fill,
              )
            : null);
  }
}
