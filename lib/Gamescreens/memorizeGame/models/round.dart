class RoundModel {
  final int memorizeTime;
  final int guessTime;
  final List<String> images;

  RoundModel({
    required this.memorizeTime,
    required this.guessTime,
    required this.images,
  });

  factory RoundModel.fromJson(Map<String, dynamic> json) {
    return RoundModel(
      memorizeTime: json['memorizeTime'],
      guessTime: json['guessTime'],
      images: List<String>.from(json['images']),
    );
  }
}