import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // for Clipboard
import 'package:firebase_database/firebase_database.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:uuid/uuid.dart';
import 'package:permission_handler/permission_handler.dart'; // Import permission handler

class ChildScreen extends StatefulWidget {
  const ChildScreen({super.key});

  @override
  State<ChildScreen> createState() => _ChildScreenState();
}

class _ChildScreenState extends State<ChildScreen> {
  final dbRef = FirebaseDatabase.instance.ref();
  late final String childCode;
  StreamSubscription<Position>? positionStream;

  String statusMessage = "Initializing...";
  String locationText = "Waiting for location...";
  bool isSharing = false;

  @override
  void initState() {
    super.initState();
    childCode = const Uuid().v4().substring(0, 6);
    _checkPermissionsAndStart(); // Ensure permission check happens early
  }

  // Check permissions and start sharing location if permissions are granted
  Future<void> _checkPermissionsAndStart() async {
    setState(() {
      statusMessage = "Checking location services...";
      isSharing = false;
    });

    // Ensure location services are enabled
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      setState(() {
        statusMessage = "⚠️ Location services are disabled.";
      });
      return;
    }

    // Request permission using permission_handler
    PermissionStatus permissionStatus = await Permission.locationWhenInUse.request();

    if (permissionStatus.isDenied) {
      // If permission is denied, show the status message
      setState(() {
        statusMessage = "⚠️ Location permission denied.";
      });
      return;
    }

    if (permissionStatus.isPermanentlyDenied) {
      // If permission is permanently denied, show the settings button
      setState(() {
        statusMessage = "⚠️ Location permission permanently denied. Please enable it from settings.";
        isSharing = false;
      });
      return;
    }

    // If permissions are granted, begin sharing location
    setState(() {
      statusMessage = "Sharing location...";
      isSharing = true;
    });

    _startSharingLocation();
  }

  // Start sharing location
  void _startSharingLocation() {
    positionStream?.cancel();

    positionStream = Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.best,
        distanceFilter: 5,
      ),
    ).listen((Position pos) async {
      String address = "Unknown";
      try {
        List<Placemark> placemarks = await placemarkFromCoordinates(pos.latitude, pos.longitude);
        if (placemarks.isNotEmpty) {
          final p = placemarks.first;
          address = [
            p.street,
            p.subLocality,
            p.locality,
            p.administrativeArea,
            p.country
          ].where((e) => e != null && e.isNotEmpty).join(", ");
        }
      } catch (_) {
        address = "Unable to fetch address";
      }

      try {
        await dbRef.child("locations/$childCode").set({
          "lat": pos.latitude,
          "lng": pos.longitude,
          "address": address,
          "timestamp": DateTime.now().toIso8601String(),
        });
      } catch (e) {
        print("Failed to write to Firebase: $e");
      }

      setState(() {
        locationText = "Lat: ${pos.latitude.toStringAsFixed(6)}, Lng: ${pos.longitude.toStringAsFixed(6)}\nAddress: $address";
      });
    });
  }

  // Open app settings if location permission is permanently denied
  void _openLocationSettings() {
    openAppSettings(); // This opens the app settings page where the user can enable location permissions
  }

  @override
  void dispose() {
    positionStream?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Child Screen")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SelectableText(
              "Your Code:",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SelectableText(
                  childCode,
                  style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, letterSpacing: 2),
                ),
                IconButton(
                  icon: const Icon(Icons.copy),
                  tooltip: "Copy Code",
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: childCode));
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Code copied to clipboard!")),
                    );
                  },
                ),
              ],
            ),
            const SizedBox(height: 30),
            Text(
              statusMessage,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: statusMessage.startsWith("⚠️") ? Colors.red : Colors.green,
                fontSize: 16,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 20),
            if (isSharing)
              Expanded(
                child: SingleChildScrollView(
                  child: Text(
                    locationText,
                    style: const TextStyle(fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            if (!isSharing)
              ElevatedButton.icon(
                onPressed: _checkPermissionsAndStart,
                icon: const Icon(Icons.refresh),
                label: const Text("Retry Location Permission"),
              ),
            if (statusMessage.startsWith("⚠️ Location permission permanently denied"))
              ElevatedButton(
                onPressed: _openLocationSettings,
                child: const Text("Open Settings"),
              ),
          ],
        ),
      ),
    );
  }
}