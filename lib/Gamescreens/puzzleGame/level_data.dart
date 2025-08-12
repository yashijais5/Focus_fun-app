class LevelData {
  final int timer;
  final int limit;
  final List<ItemData>? leftItems;
  final List<ItemData>? centerItems;
  final List<ItemData>? rightItems;
  final List<ConnectionData> connections;

  LevelData({
    required this.timer,
    required this.limit,
    this.leftItems,
    this.centerItems,
    this.rightItems,
    required this.connections,
  });

  factory LevelData.fromJson(Map<String, dynamic> json) {
    return LevelData(
      timer: json['timer'],
      limit: json['limit'],
      leftItems:
          (json['leftItems'] as List?)
              ?.map((item) => ItemData.fromJson(item))
              .toList(),
      centerItems:
          (json['centerItems'] as List?)
              ?.map((item) => ItemData.fromJson(item))
              .toList(),
      rightItems:
          (json['rightItems'] as List?)
              ?.map((item) => ItemData.fromJson(item))
              .toList(),
      connections:
          (json['connections'] as List)
              .map((c) => ConnectionData.fromJson(c))
              .toList(),
    );
  }
}

class ItemData {
  final int id;
  final String image;
  final String type;
  final String? name;

  ItemData({
    required this.id,
    required this.image,
    required this.type,
    this.name,
  });

  factory ItemData.fromJson(Map<String, dynamic> json) {
    return ItemData(
      id: json['id'],
      image: json['image'],
      type: json['type'],
      name: json['name'] as String?,
    );
  }
}

class ConnectionData {
  final int from;
  final int to;
  final int? via;

  ConnectionData({required this.from, required this.to, this.via});

  factory ConnectionData.fromJson(Map<String, dynamic> json) =>
      ConnectionData(from: json['from'], to: json['to'], via: json['via']);
}