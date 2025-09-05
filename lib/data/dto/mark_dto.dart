class MarkDto{
  final int? id;
  final int? serviceId;
  final int? sortId;
  final String? image;

  MarkDto({required this.id, required this.serviceId, required this.sortId, required this.image});


  factory MarkDto.fromJson(Map<String, dynamic> json){
    return MarkDto(
        id: json['id'],
        serviceId: json['serviceId'],
        sortId: json['sortId'],
        image: json['image']);
  }
}