import 'segment_moduel.dart';



class FlagData {
  final String country;
  final String? image;
  final List<Segment> segments;
  final List<String> colors;

  FlagData({
    required this.country,
    this.image,
    required this.segments,
    required this.colors,
  });

  factory FlagData.fromJson(Map<String, dynamic> json) {
    return FlagData(
      country: json['country'],
      image: json['image'],
      segments: (json['segments'] as List)
          .map((s) => Segment.fromJson(s))
          .toList(),
      colors: json.containsKey('colors')
          ? List<String>.from(json['colors'])
          : [],
    );
  }
}
