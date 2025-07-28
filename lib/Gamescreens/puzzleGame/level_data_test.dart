class Item {
  final int id;
  final String image;
  final String type;

  Item({required this.id, required this.image, required this.type});

  factory Item.fromJson(Map<String, dynamic> json) {
    return Item(
      id: json['id'],
      image: json['image'],
      type: json['type'],
    );
  }
}

class Connection {
  final int from;
  final int to;

  Connection({required this.from, required this.to});

  factory Connection.fromJson(Map<String, dynamic> json) {
    return Connection(
      from: json['from'],
      to: json['to'],
    );
  }
}

class LevelData {
  final int timer;
  final List<Item> leftItems;
  final List<Item> rightItems;
  final List<Connection> connections;

  LevelData({
    required this.timer,
    required this.leftItems,
    required this.rightItems,
    required this.connections,
  });

  factory LevelData.fromJson(Map<String, dynamic> json) {
    return LevelData(
      timer: json['timer'],
      leftItems: (json['leftItems'] as List).map((e) => Item.fromJson(e)).toList(),
      rightItems: (json['rightItems'] as List).map((e) => Item.fromJson(e)).toList(),
      connections: (json['connections'] as List).map((e) => Connection.fromJson(e)).toList(),
    );
  }

  bool checkUserMatches(Map<int, int> userMatches) {
    final Set<String> correctSet = connections.map((c) {
      return _sortedPairKey(c.from, c.to);
    }).toSet();

    for (final entry in userMatches.entries) {
      final key = _sortedPairKey(entry.key, entry.value);
      if (!correctSet.contains(key)) {
        return false;
      }
    }

    return userMatches.length == correctSet.length;
  }

  String _sortedPairKey(int a, int b) {
    final sorted = [a, b]..sort();
    return '${sorted[0]}-${sorted[1]}';
  }
}
