import 'segment_moduel.dart';



class FlagData {
  final String country;
  final List<Segment> segments;
  final List<String> colors;
  final String? logo;

  FlagData({
    required this.country,
    required this.segments,
    required this.colors,
    this.logo,
  });

  factory FlagData.fromJson(Map<String, dynamic> json) {
    return FlagData(
      country: json['country'],
      segments: (json['segments'] as List)
          .map((s) => Segment.fromJson(s))
          .toList(),
      colors: List<String>.from(json['colors']),
      logo: json['logo'],
    );
  }
}
