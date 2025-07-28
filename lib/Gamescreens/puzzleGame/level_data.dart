// import 'dart:convert';
// import 'package:flutter/services.dart' show rootBundle;

// class Item {
//   final int id;
//   final String image;
//   final String type;

//   Item({required this.id, required this.image, required this.type});

//   factory Item.fromJson(Map<String, dynamic> json) {
//     return Item(id: json['id'], image: json['image'], type: json['type']);
//   }
// }

// class Connection {
//   final int from;
//   final int to;

//   Connection({required this.from, required this.to});

//   factory Connection.fromJson(Map<String, dynamic> json) {
//     return Connection(from: json['from'], to: json['to']);
//   }
// }

// class Level {
//   List<ConnectItem> leftItems;
//   List<ConnectItem> rightItems;
//   List<Pair<int, int>> connections; // example: [(0, 2), (1, 1), ...]
//   int timer;
// }
// Future<List<Level>> loadLevels() async {
//   final String response = await rootBundle.loadString('assets/levels.json');
//   final data = jsonDecode(response) as Map<String, dynamic>;
//   return (data['levels'] as List).map((json) => Level.fromJson(json)).toList();
// }
import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;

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

class Level {
  final List<Item> leftItems;
  final List<Item> rightItems;
  final List<({int left, int right})> connections;
  final int timer;

  Level({
    required this.leftItems,
    required this.rightItems,
    required this.connections,
    required this.timer,
  });

  factory Level.fromJson(Map<String, dynamic> json) {
    return Level(
      leftItems: (json['leftItems'] as List)
          .map((item) => Item.fromJson(item))
          .toList(),
      rightItems: (json['rightItems'] as List)
          .map((item) => Item.fromJson(item))
          .toList(),
      connections: (json['connections'] as List)
    .map((conn) => (left: conn['from'] as int, right: conn['to'] as int))
    .toList(),
      timer: json['timer'] ?? 60,
    );
  }
}

Future<List<Level>> loadLevels() async {
  final String response = await rootBundle.loadString('assets/levels.json');
  final data = jsonDecode(response) as Map<String, dynamic>;
  return (data['levels'] as List)
      .map((json) => Level.fromJson(json))
      .toList();
}
