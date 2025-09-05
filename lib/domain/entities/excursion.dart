import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Excursion{
  final int id;
  final int sortId;
  final String title;
  final String description;
  final DateTime date;
  final StatefulWidget image;
  final Image? mapImage;
  bool isUnavailable;
  bool isTestExcursion = false;

  Excursion({
    required this.id,
    required this.sortId,
    required this.title,
    required this.description,
    required this.date,
    required this.image,
    this.isUnavailable = false,
    this.mapImage
  });

  void setTestStatus(bool isTest) => isTestExcursion = isTest;
  void setUnavailable(bool isUnavailable) => this.isUnavailable = isUnavailable;


  @override
  String toString() {
    return 'Excursion{id: $id, sortId:$sortId, title: $title,'
        ' description: $description, date: $date, image: $image,'
        ' mapImage: $mapImage, isTestExcursion:$isTestExcursion}';
  }
}
