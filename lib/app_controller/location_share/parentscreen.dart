import 'dart:math';
import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:intl/intl.dart';

class ParentScreens extends StatefulWidget {
  const ParentScreens({super.key});

  @override
  State<ParentScreens> createState() => _ParentScreenState();
}

class _ParentScreenState extends State<ParentScreens> {
  final dbRef = FirebaseDatabase.instance.ref();
  final TextEditingController codeController = TextEditingController();

  GoogleMapController? mapController;
  bool isFullScreenMap = false;

  List<ChildData> children = [];
  ChildData? selectedChild;
  List<GeoLog> geoLogs = [];

  @override
  void initState() {
    super.initState();
    AwesomeNotifications().initialize(
      null,
      [
        NotificationChannel(
          channelKey: 'safety_alerts',
          channelName: 'Safety Alerts',
          channelDescription: 'Notifications for child movement alerts',
          defaultColor: Colors.red,
          importance: NotificationImportance.High,
        ),
      ],
    );
  }

  void _trackChild() {
    final code = codeController.text.trim();
    if (code.isEmpty) return;
    if (children.any((c) => c.code == code)) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Child code '$code' is already tracked.")),
      );
      return;
    }

    final child = ChildData(code: code);
    children.add(child);

    dbRef.child("locations/$code").onValue.listen((event) {
      final data = event.snapshot.value as Map?;
      if (data != null) {
        final lat = data["lat"];
        final lng = data["lng"];
        final addr = data["address"] ?? "";
        final location = LatLng(lat, lng);

        setState(() {
          child.location = location;
          child.address = addr;
          child.distance = selectedChild?.location == null
              ? null
              : _calculateDistance(
                  selectedChild!.location!.latitude,
                  selectedChild!.location!.longitude,
                  lat,
                  lng,
                );
          // Check if child is outside their own range
          child.isOutside = (child.distance != null && child.distance! > child.range);
        });

        _handleGeoFencing(child);

        if (selectedChild?.code == code && mapController != null) {
          mapController!.animateCamera(CameraUpdate.newLatLng(location));
        }
      }
    });

    setState(() {
      selectedChild ??= child;
      codeController.clear();
    });
  }

  void _handleGeoFencing(ChildData child) {
    final isOutside = (child.range > 0 && child.distance != null && child.distance! > child.range);

    if (isOutside && !child.hasNotified) {
      _sendNotification(child);
      geoLogs.add(GeoLog(
        timestamp: DateTime.now(),
        code: child.code,
        distance: child.distance!,
        isOutside: true,
      ));
      child.hasNotified = true;
    } else if (!isOutside && child.hasNotified) {
      geoLogs.add(GeoLog(
        timestamp: DateTime.now(),
        code: child.code,
        distance: child.distance!,
        isOutside: false,
      ));
      child.hasNotified = false;
    }

    setState(() {
      child.isOutside = isOutside;
    });
  }

  void _sendNotification(ChildData child) {
    AwesomeNotifications().createNotification(
      content: NotificationContent(
        id: DateTime.now().millisecondsSinceEpoch % 100000,
        channelKey: 'safety_alerts',
        title: '⚠ Child ${child.code} Alert',
        body:
            'Child ${child.code} is outside the safe range (${child.distance!.toStringAsFixed(1)} m)',
      ),
    );
  }

  double _calculateDistance(double lat1, double lon1, double lat2, double lon2) {
    const R = 6371000; // Earth radius in meters
    final dLat = _degToRad(lat2 - lat1);
    final dLon = _degToRad(lon2 - lon1);
    final a = sin(dLat / 2) * sin(dLat / 2) +
        cos(_degToRad(lat1)) * cos(_degToRad(lat2)) * sin(dLon / 2) * sin(dLon / 2);
    final c = 2 * atan2(sqrt(a), sqrt(1 - a));
    return R * c;
  }

  double _degToRad(double deg) => deg * (pi / 180);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Parent Tracker"),
        backgroundColor: Colors.deepPurple,
        actions: [
          IconButton(
            icon: Icon(isFullScreenMap ? Icons.fullscreen_exit : Icons.fullscreen),
            onPressed: () => setState(() => isFullScreenMap = !isFullScreenMap),
            tooltip: isFullScreenMap ? "Exit Fullscreen" : "Fullscreen Map",
          ),
        ],
      ),
      body: Column(
        children: [
          if (!isFullScreenMap)
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: codeController,
                      decoration: const InputDecoration(
                        labelText: "Enter Child Code",
                        border: OutlineInputBorder(),
                        prefixIcon: Icon(Icons.person),
                      ),
                      onSubmitted: (_) => _trackChild(),
                    ),
                  ),
                  const SizedBox(width: 10),
                  ElevatedButton(
                    onPressed: _trackChild,
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple),
                    child: const Text("Add Child"),
                  ),
                ],
              ),
            ),
          if (!isFullScreenMap && children.isNotEmpty)
            SizedBox(
              height: 180,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: children.length,
                itemBuilder: (context, index) {
                  final child = children[index];
                  final selected = selectedChild?.code == child.code;
                  final rangeController = TextEditingController(text: child.range.toStringAsFixed(0));

                  return GestureDetector(
                    onTap: () => setState(() => selectedChild = child),
                    child: Card(
                      elevation: selected ? 5 : 2,
                      color: selected ? Colors.blue.shade100 : Colors.white,
                      margin: const EdgeInsets.all(8),
                      child: Container(
                        width: 160,
                        padding: const EdgeInsets.all(8),
                        child: Column(
                          children: [
                            Text("👤 ${child.code}", style: const TextStyle(fontWeight: FontWeight.bold)),
                            if (child.distance != null)
                              Text("${child.distance!.toStringAsFixed(1)} m away"),
                            const SizedBox(height: 6),
                            TextField(
                              controller: rangeController,
                              keyboardType: TextInputType.number,
                              decoration: const InputDecoration(
                                labelText: "Range (meters)",
                                isDense: true,
                                border: OutlineInputBorder(),
                                contentPadding: EdgeInsets.symmetric(vertical: 6, horizontal: 8),
                              ),
                              onSubmitted: (value) {
                                final newRange = double.tryParse(value);
                                if (newRange != null) {
                                  setState(() {
                                    child.range = newRange;
                                    // Recalculate distance check for geo-fencing when range updates
                                    if (child.distance != null) {
                                      child.isOutside = child.distance! > child.range;
                                    }
                                  });
                                }
                              },
                            ),
                            const SizedBox(height: 6),
                            child.isOutside
                                ? const Icon(Icons.warning, color: Colors.red, size: 28)
                                : child.range > 0
                                    ? const Icon(Icons.check_circle, color: Colors.green, size: 28)
                                    : const SizedBox.shrink(),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          Expanded(
            flex: isFullScreenMap ? 12 : 6,
            child: selectedChild?.location == null
                ? const Center(child: Text("No Location Yet"))
                : GoogleMap(
                    initialCameraPosition: CameraPosition(
                      target: selectedChild!.location!,
                      zoom: 15,
                    ),
                    markers: {
                      Marker(
                        markerId: MarkerId(selectedChild!.code),
                        position: selectedChild!.location!,
                        infoWindow: InfoWindow(title: selectedChild!.code, snippet: selectedChild!.address),
                        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
                      ),
                    },
                    circles: {
                      if (selectedChild!.range > 0)
                        Circle(
                          circleId: CircleId("range_${selectedChild!.code}"),
                          center: selectedChild!.location!,
                          radius: selectedChild!.range,
                          strokeColor: Colors.red,
                          fillColor: Colors.red.withOpacity(0.2),
                          strokeWidth: 2,
                        )
                    },
                    onMapCreated: (controller) => mapController = controller,
                  ),
          ),
          if (!isFullScreenMap && geoLogs.isNotEmpty)
            Expanded(
              flex: 4,
              child: Column(
                children: [
                  const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Text(
                      "Geo-fence Logs",
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                  Expanded(
                    child: ListView.builder(
                      itemCount: geoLogs.length,
                      itemBuilder: (context, index) {
                        final log = geoLogs[geoLogs.length - 1 - index];
                        return ListTile(
                          leading: Icon(
                            log.isOutside ? Icons.warning : Icons.check,
                            color: log.isOutside ? Colors.red : Colors.green,
                          ),
                          title: Text("${log.code} ${log.isOutside ? "Exited Range" : "Re-entered Range"}"),
                          subtitle: Text(
                            "${log.distance.toStringAsFixed(1)} meters at ${DateFormat('HH:mm:ss').format(log.timestamp)}",
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class ChildData {
  final String code;
  LatLng? location;
  String address;
  double? distance;
  double range; // individual range per child
  bool isOutside;
  bool hasNotified;

  ChildData({
    required this.code,
    this.location,
    this.address = "",
    this.distance,
    this.range = 100, // default range 100 meters
    this.isOutside = false,
    this.hasNotified = false,
  });
}

class GeoLog {
  final DateTime timestamp;
  final String code;
  final double distance;
  final bool isOutside;

  GeoLog({
    required this.timestamp,
    
    required this.code,
    required this.distance,
    required this.isOutside,
  });
}