import 'dart:ui';

import 'level_data.dart';

bool isValidConnection(int from, int to, List<Connection> connections) {
  return connections.any((conn) => conn.from == from && conn.to == to);
}

int? findNearestConnection(List<Offset> positions, int id, Offset position) {
  for (int i = 0; i < positions.length; i++) {
    if (i != id && (position - positions[i]).distance < 50) {
      return i;
    }
  }
  return null;
}
