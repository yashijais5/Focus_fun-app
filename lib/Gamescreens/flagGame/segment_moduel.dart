class Segment {
  final String shape;
  final double? x;
  final double? y;
  final double? width;
  final double? height;
  final double? cx;
  final double? cy;
  final double? r;

  Segment({
    required this.shape,
    this.x,
    this.y,
    this.width,
    this.height,
    this.cx,
    this.cy,
    this.r,
  });

  factory Segment.fromJson(Map<String, dynamic> json) {
    return Segment(
      shape: json['shape'],
      x: (json['x'] as num?)?.toDouble(),
      y: (json['y'] as num?)?.toDouble(),
      width: (json['width'] as num?)?.toDouble(),
      height: (json['height'] as num?)?.toDouble(),
      cx: (json['cx'] as num?)?.toDouble(),
      cy: (json['cy'] as num?)?.toDouble(),
      r: (json['r'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'shape': shape,
      'x': x,
      'y': y,
      'width': width,
      'height': height,
      'cx': cx,
      'cy': cy,
      'r': r,
    };
  }
}
