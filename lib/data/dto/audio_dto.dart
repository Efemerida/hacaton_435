class AudioDto{
  final String? link;
  final String? name;


  AudioDto({required this.link, required this.name});


  factory AudioDto.fromJson(Map<String, dynamic> json){
    return AudioDto(
        link: json['link'],
        name: json['name']
    );
  }
}