
/*class FlagData {
  final String country;
  final List<Segment> segments;
  final List<String> colors;
  final String? logo;

  FlagData({required this.country, required this.segments, required this.colors, this.logo});

  factory FlagData.fromJson(Map<String, dynamic> json) {
    return FlagData(
      country: json['country'],
      colors: List<String>.from(json['colors']),
      logo: json['logo'],
      segments: (json['segments'] as List).map((e) => Segment.fromJson(e)).toList(),
    );
  }
}

class Segment {
  final String name;
  final String shape;
  final double x, y, width, height;
  final bool hasLogo;

  Segment({
    required this.name,
    required this.shape,
    required this.x,
    required this.y,
    required this.width,
    required this.height,
    this.hasLogo = false,
  });

  factory Segment.fromJson(Map<String, dynamic> json) {
    return Segment(
      name: json['name'],
      shape: json['shape'],
      x: (json['x'] as num).toDouble(),
      y: (json['y'] as num).toDouble(),
      width: (json['width'] as num).toDouble(),
      height: (json['height'] as num).toDouble(),
      hasLogo: json['hasLogo'] ?? false,
    );
  }
}*/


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
      colors: List<String>.from(json['colors']),
      logo: json['logo'],
      segments:
          (json['segments'] as List).map((e) => Segment.fromJson(e)).toList(),
    );
  }
}

class Segment {
  final String name;
  final String shape;
  // For rectangles
  final double? x, y, width, height;
  // For circles
  final double? cx, cy, r;
  final bool hasLogo;

  Segment({
    required this.name,
    required this.shape,
    this.x,
    this.y,
    this.width,
    this.height,
    this.cx,
    this.cy,
    this.r,
    this.hasLogo = false,
  });

  factory Segment.fromJson(Map<String, dynamic> json) {
    return Segment(
      name: json['name'],
      shape: json['shape'],
      x: json.containsKey('x') ? (json['x'] as num).toDouble() : null,
      y: json.containsKey('y') ? (json['y'] as num).toDouble() : null,
      width: json.containsKey('width') ? (json['width'] as num).toDouble() : null,
      height: json.containsKey('height') ? (json['height'] as num).toDouble() : null,
      cx: json.containsKey('cx') ? (json['cx'] as num).toDouble() : null,
      cy: json.containsKey('cy') ? (json['cy'] as num).toDouble() : null,
      r: json.containsKey('r') ? (json['r'] as num).toDouble() : null,
      hasLogo: json['hasLogo'] ?? false,
    );
  }
}
