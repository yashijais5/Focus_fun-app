class LevelData {
  final int level;
  final int duration;
  final int maxNumber;
  final int numberCount;
  final int gridSize;
  final String backgroundColor;

  LevelData({
    required this.level,
    required this.duration,
    required this.maxNumber,
    required this.numberCount,
    required this.gridSize,
    required this.backgroundColor,
  });

  factory LevelData.fromJson(Map<String, dynamic> json) {
    return LevelData(
      level: json['level'],
      duration: json['duration'],
      maxNumber: json['maxNumber'],
      numberCount: json['numberCount'],
      gridSize: json['gridSize'],
      backgroundColor: json['backgroundColor'],
    );
  }
}
