// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'dart:convert';
// import 'dart:typed_data';

// class ParentControlPage extends StatefulWidget {
//   const ParentControlPage({Key? key}) : super(key: key);

//   @override
//   State<ParentControlPage> createState() => _ParentControlPageState();
// }

// class _ParentControlPageState extends State<ParentControlPage> {
//   static const platform = MethodChannel('com.adsservice.focusfun');

//   bool isProtectionOn = false;
//   List<Map<String, dynamic>> installedApps = [];
//   Set<String> selectedApps = {};

//   @override
//   void initState() {
//     super.initState();
//     loadPreferences();
//     fetchInstalledApps();
//   }

//   /// Load saved preferences when app launches
//   Future<void> loadPreferences() async {
//     final prefs = await SharedPreferences.getInstance();
//     final savedToggle = prefs.getBool('vpn_enabled') ?? false;
//     final savedApps = prefs.getStringList('selected_apps') ?? [];

//     setState(() {
//       isProtectionOn = savedToggle;
//       selectedApps = savedApps.toSet();
//     });

//     // Optionally verify with platform side if VPN is running
//   }

//   /// Save VPN toggle and selected apps to SharedPreferences
//   Future<void> savePreferences() async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setBool('vpn_enabled', isProtectionOn);
//     await prefs.setStringList('selected_apps', selectedApps.toList());
//   }

//   Future<void> fetchInstalledApps() async {
//     try {
//       final result = await platform.invokeMethod<List<dynamic>>('getInstalledApps');
//       if (result == null) return;

//       List<Map<String, dynamic>> apps = result.map<Map<String, dynamic>>((item) {
//         if (item is Map<dynamic, dynamic>) {
//           return item.map((key, value) => MapEntry(key.toString(), value));
//         } else {
//           throw const FormatException("Invalid app format");
//         }
//       }).toList();

//       setState(() {
//         installedApps = apps;
//       });
//     } catch (e) {
//       print("Error fetching apps: $e");
//     }
//   }

// Future<void> toggleProtection(bool value) async {
//   try {
//     if (value) {
//       await platform.invokeMethod('startVPN', {
//         'apps': selectedApps.toList(),
//       });
//     } else {
//       await platform.invokeMethod('stopVPN');
//     }

//     // 🔥 Set and save AFTER everything is done
//     setState(() {
//       isProtectionOn = value;
//     });

//     // 🔥 Use updated value for saving
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setBool('vpn_enabled', value);
//     await prefs.setStringList('selected_apps', selectedApps.toList());
//   } on PlatformException catch (e) {
//     print("Error: ${e.message}");
//   }
// }

//   void toggleAppSelection(String packageName) async {
//     setState(() {
//       if (selectedApps.contains(packageName)) {
//         selectedApps.remove(packageName);
//       } else {
//         selectedApps.add(packageName);
//       }
//     });

//     await savePreferences();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Parental App Control"),
//         centerTitle: true,
//         backgroundColor: Colors.deepPurple,
//       ),
//       body: Column(
//         children: [
//           const SizedBox(height: 20),
//           const Text(
//             'Enable App Protection',
//             style: TextStyle(fontSize: 20),
//           ),
//           Switch(
//             value: isProtectionOn,
//             onChanged: toggleProtection,
//             activeColor: Colors.green,
//             inactiveThumbColor: Colors.red,
//           ),
//           const Divider(height: 30),
//           const Text(
//             'Select Apps to Throttle',
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//           ),
//           Expanded(
//             child: installedApps.isEmpty
//                 ? const Center(child: CircularProgressIndicator())
//                 : ListView.builder(
//                     itemCount: installedApps.length,
//                     itemBuilder: (context, index) {
//                       final app = installedApps[index];
//                       Uint8List? iconBytes;
//                       try {
//                         if (app['icon'] is String) {
//                           iconBytes = base64Decode(app['icon']);
//                         }
//                       } catch (_) {}

//                       final isSelected = selectedApps.contains(app['packageName']);

//                       return CheckboxListTile(
//                         secondary: iconBytes != null
//                             ? Image.memory(iconBytes, width: 40, height: 40)
//                             : const Icon(Icons.android),
//                         title: Text(app['appLabel'] ?? ''),
//                         subtitle: Text(app['packageName'] ?? ''),
//                         value: isSelected,
//                         onChanged: (_) => toggleAppSelection(app['packageName'] ?? ''),
//                       );
//                     },
//                   ),
//           ),
//         ],
//       ),
//     );
//   }
// }


// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'dart:convert';
// import 'dart:typed_data';

// class ParentControlPage extends StatefulWidget {
//   const ParentControlPage({Key? key}) : super(key: key);

//   @override
//   State<ParentControlPage> createState() => _ParentControlPageState();
// }

// class _ParentControlPageState extends State<ParentControlPage> {
//   static const platform = MethodChannel('com.adsservice.focusfun');

//   bool isProtectionOn = false;
//   List<Map<String, dynamic>> installedApps = [];
//   Set<String> selectedApps = {};

//   @override
//   void initState() {
//     super.initState();
//     loadPreferences();
//     fetchInstalledApps();
//   }

//   /// Load saved preferences when app launches
//   Future<void> loadPreferences() async {
//     final prefs = await SharedPreferences.getInstance();
//     final savedToggle = prefs.getBool('vpn_enabled') ?? false;
//     final savedApps = prefs.getStringList('selected_apps') ?? [];

//     setState(() {
//       isProtectionOn = savedToggle;
//       selectedApps = savedApps.toSet();
//     });

//     // Optionally verify with platform side if VPN is running
//   }

//   /// Save VPN toggle and selected apps to SharedPreferences
//   Future<void> savePreferences() async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setBool('vpn_enabled', isProtectionOn);
//     await prefs.setStringList('selected_apps', selectedApps.toList());
//   }

//   Future<void> fetchInstalledApps() async {
//     try {
//       final result = await platform.invokeMethod<List<dynamic>>('getInstalledApps');
//       if (result == null) return;

//       List<Map<String, dynamic>> apps = result.map<Map<String, dynamic>>((item) {
//         if (item is Map<dynamic, dynamic>) {
//           return item.map((key, value) => MapEntry(key.toString(), value));
//         } else {
//           throw const FormatException("Invalid app format");
//         }
//       }).toList();

//       setState(() {
//         installedApps = apps;
//       });
//     } catch (e) {
//       print("Error fetching apps: $e");
//     }
//   }

//   Future<void> toggleProtection(bool value) async {
//     try {
//       if (value) {
//         await platform.invokeMethod('startVPN', {
//           'apps': selectedApps.toList(),
//         });
//       } else {
//         await platform.invokeMethod('stopVPN');
//       }

//       setState(() {
//         isProtectionOn = value;
//       });

//       await savePreferences();
//     } on PlatformException catch (e) {
//       print("Error: ${e.message}");
//     }
//   }

//   void toggleAppSelection(String packageName) async {
//     setState(() {
//       if (selectedApps.contains(packageName)) {
//         selectedApps.remove(packageName);
//       } else {
//         selectedApps.add(packageName);
//       }
//     });

//     await savePreferences();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text("Parental App Control"),
//         centerTitle: true,
//         backgroundColor: Colors.deepPurple,
//       ),
//       body: Column(
//         children: [
//           const SizedBox(height: 20),
//           const Text(
//             'Enable App Protection',
//             style: TextStyle(fontSize: 20),
//           ),
//           Switch(
//             value: isProtectionOn,
//             onChanged: toggleProtection,
//             activeColor: Colors.green,
//             inactiveThumbColor: Colors.red,
//           ),
//           const Divider(height: 30),
//           const Text(
//             'Select Apps to Throttle',
//             style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//           ),
//           Expanded(
//             child: installedApps.isEmpty
//                 ? const Center(child: CircularProgressIndicator())
//                 : ListView.builder(
//                     itemCount: installedApps.length,
//                     itemBuilder: (context, index) {
//                       final app = installedApps[index];
//                       Uint8List? iconBytes;
//                       try {
//                         if (app['icon'] is String) {
//                           iconBytes = base64Decode(app['icon']);
//                         }
//                       } catch (_) {}

//                       final isSelected = selectedApps.contains(app['packageName']);

//                       return CheckboxListTile(
//                         secondary: iconBytes != null
//                             ? Image.memory(iconBytes, width: 40, height: 40)
//                             : const Icon(Icons.android),
//                         title: Text(app['appLabel'] ?? ''),
//                         subtitle: Text(app['packageName'] ?? ''),
//                         value: isSelected,
//                         onChanged: (_) => toggleAppSelection(app['packageName'] ?? ''),
//                       );
//                     },
//                   ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:shared_preferences/shared_preferences.dart';



// class AppModel {
//   final String appLabel;
//   final String packageName;
//   final String icon;

//   AppModel({required this.appLabel, required this.packageName, required this.icon});

//   factory AppModel.fromJson(Map json) {
//     return AppModel(
//       appLabel: json['appLabel'],
//       packageName: json['packageName'],
//       icon: json['icon'],
//     );
//   }
// }


// class VPNHomeScreen extends StatefulWidget {
//   @override
//   _VPNHomeScreenState createState() => _VPNHomeScreenState();
// }

// class _VPNHomeScreenState extends State<VPNHomeScreen> {
//   final MethodChannel _platform = const MethodChannel('com.adsservice.focusfun');

//   List<AppModel> _apps = [];
//   Set<String> _selectedPackages = {};
//   bool _vpnRunning = false;

//   @override
//   void initState() {
//     super.initState();
//     _requestPermissions();
//     _loadSelectedApps();
//     _getInstalledApps();
//   }

//   Future<void> _requestPermissions() async {
//     await _platform.invokeMethod('checkAndRequestPermissions');
//   }

//   Future<void> _getInstalledApps() async {
//     final result = await _platform.invokeMethod('getInstalledApps');
//     if (result is List) {
//       setState(() {
//         _apps = result.map((e) => AppModel.fromJson(e)).toList();
//       });
//     }
//   }

//   Future<void> _loadSelectedApps() async {
//     final prefs = await SharedPreferences.getInstance();
//     setState(() {
//       _selectedPackages = prefs.getStringList('selectedApps')?.toSet() ?? {};
//     });
//   }

//   Future<void> _saveSelectedApps() async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setStringList('selectedApps', _selectedPackages.toList());
//   }

//   void _toggleApp(String packageName) {
//     setState(() {
//       if (_selectedPackages.contains(packageName)) {
//         _selectedPackages.remove(packageName);
//       } else {
//         _selectedPackages.add(packageName);
//       }
//     });
//     _saveSelectedApps();
//   }

//   Future<void> _startVPN() async {
//     await _platform.invokeMethod('startVPN', {
//       'apps': _selectedPackages.toList(),
//     });
//     setState(() {
//       _vpnRunning = true;
//     });
//   }

//   Future<void> _stopVPN() async {
//     await _platform.invokeMethod('stopVPN');
//     setState(() {
//       _vpnRunning = false;
//     });
//   }

//   Widget _buildAppTile(AppModel app) {
//     final isSelected = _selectedPackages.contains(app.packageName);
//     return ListTile(
//       leading: CircleAvatar(
//         backgroundImage: MemoryImage(base64Decode(app.icon)),
//       ),
//       title: Text(app.appLabel),
//       trailing: Checkbox(
//         value: isSelected,
//         onChanged: (_) => _toggleApp(app.packageName),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("VPN App Selector"),
//         actions: [
//           IconButton(
//             icon: Icon(Icons.refresh),
//             onPressed: _getInstalledApps,
//           )
//         ],
//       ),
//       body: Column(
//         children: [
//           Expanded(
//             child: _apps.isEmpty
//                 ? Center(child: CircularProgressIndicator())
//                 : ListView.builder(
//                     itemCount: _apps.length,
//                     itemBuilder: (context, index) => _buildAppTile(_apps[index]),
//                   ),
//           ),
//           Padding(
//             padding: const EdgeInsets.symmetric(vertical: 40.0),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 ElevatedButton.icon(
//                   icon: Icon(Icons.vpn_lock),
//                   label: Text("Start VPN"),
//                   onPressed: _startVPN,
//                 ),
//                 ElevatedButton.icon(
//                   icon: Icon(Icons.stop),
//                   label: Text("Stop VPN"),
//                   style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
//                   onPressed: _stopVPN,
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }


// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class AppModel {
//   final String appLabel;
//   final String packageName;
//   final String icon;

//   AppModel({required this.appLabel, required this.packageName, required this.icon});

//   factory AppModel.fromJson(Map json) {
//     return AppModel(
//       appLabel: json['appLabel'],
//       packageName: json['packageName'],
//       icon: json['icon'],
//     );
//   }
// }

// class VPNHomeScreen extends StatefulWidget {
//   @override
//   _VPNHomeScreenState createState() => _VPNHomeScreenState();
// }

// class _VPNHomeScreenState extends State<VPNHomeScreen> {
//   final MethodChannel _platform = const MethodChannel('com.adsservice.focusfun');

//   List<AppModel> _apps = [];
//   Set<String> _selectedPackages = {};

//   @override
//   void initState() {
//     super.initState();
//     _requestPermissions();
//     _loadSelectedApps();
//     _getInstalledApps();
//   }

//   Future<void> _requestPermissions() async {
//     await _platform.invokeMethod('checkAndRequestPermissions');
//   }

//   Future<void> _getInstalledApps() async {
//     final result = await _platform.invokeMethod('getInstalledApps');
//     if (result is List) {
//       setState(() {
//         _apps = result.map((e) => AppModel.fromJson(e)).toList();
//       });
//     }
//   }

//   Future<void> _loadSelectedApps() async {
//     final prefs = await SharedPreferences.getInstance();
//     setState(() {
//       _selectedPackages = prefs.getStringList('selectedApps')?.toSet() ?? {};
//     });
//   }

//   Future<void> _saveSelectedApps() async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setStringList('selectedApps', _selectedPackages.toList());
//   }

//   Future<void> _updateVpnService() async {
//     if (_selectedPackages.isNotEmpty) {
//       await _platform.invokeMethod('startVPN', {
//         'apps': _selectedPackages.toList(),
//       });
//     } else {
//       await _platform.invokeMethod('stopVPN');
//     }
//   }

//   void _toggleApp(String packageName, bool enabled) {
//     setState(() {
//       if (enabled) {
//         _selectedPackages.add(packageName);
//       } else {
//         _selectedPackages.remove(packageName);
//       }
//     });
//     _saveSelectedApps();
//     _updateVpnService();
//   }

//   Widget _buildAppTile(AppModel app) {
//     final isSelected = _selectedPackages.contains(app.packageName);
//     return ListTile(
//       leading: CircleAvatar(
//         backgroundImage: MemoryImage(base64Decode(app.icon)),
//       ),
//       title: Text(app.appLabel),
//       trailing: Switch(
//         value: isSelected,
//         onChanged: (value) => _toggleApp(app.packageName, value),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("App VPN Control"),
//         actions: [
//           IconButton(
//             icon: Icon(Icons.refresh),
//             onPressed: _getInstalledApps,
//           ),
//         ],
//       ),
//       body: _apps.isEmpty
//           ? Center(child: CircularProgressIndicator())
//           : ListView.builder(
//               itemCount: _apps.length,
//               itemBuilder: (context, index) => _buildAppTile(_apps[index]),
//             ),
//     );
//   }
// }


import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:installed_apps/installed_apps.dart';
import 'package:installed_apps/app_info.dart';




class AppListPagess extends StatefulWidget {
  @override
  _AppListPageStatess createState() => _AppListPageStatess();
}

class _AppListPageStatess extends State<AppListPagess> {
  static const platform = MethodChannel('com.adsservice.focusfun');

  List<AppInfo> allApps = [];
  Set<String> selectedAppPackages = Set<String>();
  bool isVpnOn = false;

  @override
  void initState() {
    super.initState();
    loadApps();
    loadSelectedApps();
  }

  Future<void> loadApps() async {
    List<AppInfo> apps = await InstalledApps.getInstalledApps(true, true);
    apps.sort((a, b) => a.name.toLowerCase().compareTo(b.name.toLowerCase()));
    setState(() {
      allApps = apps;
    });
  }

  Future<void> loadSelectedApps() async {
    final prefs = await SharedPreferences.getInstance();
    final savedList = prefs.getStringList('selectedApps') ?? [];
    setState(() {
      selectedAppPackages = savedList.toSet();
    });
  }

  Future<void> saveSelectedApps() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList('selectedApps', selectedAppPackages.toList());
  }

  void toggleSelection(String packageName) {
    setState(() {
      if (selectedAppPackages.contains(packageName)) {
        selectedAppPackages.remove(packageName);
      } else {
        selectedAppPackages.add(packageName);
      }
    });
    saveSelectedApps();
  }

  Future<void> toggleVpn(bool value) async {
    setState(() {
      isVpnOn = value;
    });

    try {
      if (isVpnOn) {
        final result = await platform.invokeMethod('startVPN', {
          'apps': selectedAppPackages.toList(),
        });
        print(result);
      } else {
        final result = await platform.invokeMethod('stopVPN');
        print(result);
      }
    } on PlatformException catch (e) {
      print("Failed to toggle VPN: '${e.message}'.");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Installed Apps')),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.all(10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('VPN', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
                Switch(
                  value: isVpnOn,
                  onChanged: (val) => toggleVpn(val),
                ),
              ],
            ),
          ),
          Expanded(
            child: allApps.isEmpty
                ? Center(child: CircularProgressIndicator())
                : ListView.builder(
                    padding: EdgeInsets.all(10),
                    itemCount: allApps.length,
                    itemBuilder: (context, index) {
                      final app = allApps[index];
                      final isSelected = selectedAppPackages.contains(app.packageName);

                      return Container(
                        margin: EdgeInsets.symmetric(vertical: 6),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border.all(color: Colors.black),
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.4),
                              blurRadius: 6,
                              offset: Offset(2, 4),
                            ),
                          ],
                        ),
                        child: ListTile(
                          leading: app.icon != null
                              ? Image.memory(app.icon!, width: 40, height: 40)
                              : Icon(Icons.android),
                          title: Text(app.name, style: TextStyle(fontWeight: FontWeight.w600)),
                          subtitle: Text(app.packageName, style: TextStyle(fontSize: 12, color: Colors.grey)),
                          trailing: Checkbox(
                            value: isSelected,
                            onChanged: (_) => toggleSelection(app.packageName),
                          ),
                          onTap: () => toggleSelection(app.packageName),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

// class AppModel {
//   final String appLabel;
//   final String packageName;
//   final String icon;

//   AppModel({
//     required this.appLabel,
//     required this.packageName,
//     required this.icon,
//   });

//   factory AppModel.fromJson(Map<dynamic, dynamic> json) {
//     return AppModel(
//       appLabel: json['appName'] ?? '',
//       packageName: json['packageName'] ?? '',
//       icon: json['icon'] ?? '',
//     );
//   }
// }

// class VPNHomeScreen extends StatefulWidget {
//   @override
//   _VPNHomeScreenState createState() => _VPNHomeScreenState();
// }

// class _VPNHomeScreenState extends State<VPNHomeScreen> {
//   final MethodChannel _platform = const MethodChannel('com.adsservice.focusfun');

//   List<AppModel> _apps = [];
//   Set<String> _selectedPackages = {};

//   @override
//   void initState() {
//     super.initState();
//     _loadSelectedApps();
//     _getInstalledApps();
//   }

//   Future<void> _getInstalledApps() async {
//     try {
//       final result = await _platform.invokeMethod('getInstalledApps');
//       if (result is List) {
//         setState(() {
//           _apps = result
//               .map((e) => AppModel.fromJson(Map<String, dynamic>.from(e)))
//               .toList();
//         });
//       }
//     } catch (e) {
//       print("Error getting installed apps: $e");
//     }
//   }

//   Future<void> _loadSelectedApps() async {
//     final prefs = await SharedPreferences.getInstance();
//     setState(() {
//       _selectedPackages = prefs.getStringList('selectedApps')?.toSet() ?? {};
//     });
//   }

//   Future<void> _saveSelectedApps() async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.setStringList('selectedApps', _selectedPackages.toList());
//   }

//   Future<void> _updateVpnService() async {
//     try {
//       if (_selectedPackages.isNotEmpty) {
//         await _platform.invokeMethod('startVPN', {
//           'selectedApps': _selectedPackages.toList(),
//         });
//       } else {
//         await _platform.invokeMethod('stopVPN');
//       }
//     } catch (e) {
//       print("VPN update error: $e");
//     }
//   }

//   void _toggleApp(String packageName, bool enabled) {
//     setState(() {
//       if (enabled) {
//         _selectedPackages.add(packageName);
//       } else {
//         _selectedPackages.remove(packageName);
//       }
//     });
//     _saveSelectedApps();
//     _updateVpnService();
//   }

//   Widget _buildAppTile(AppModel app) {
//     final isSelected = _selectedPackages.contains(app.packageName);
//     return ListTile(
//       leading: CircleAvatar(
//         backgroundImage: MemoryImage(base64Decode(app.icon)),
//       ),
//       title: Text(app.packageName),

//       trailing: Switch(
//         value: isSelected,
//         onChanged: (value) => _toggleApp(app.packageName, value),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("App VPN Control"),
//         actions: [
//           IconButton(
//             icon: Icon(Icons.refresh),
//             onPressed: _getInstalledApps,
//           ),
//         ],
//       ),
//       body: _apps.isEmpty
//           ? Center(child: CircularProgressIndicator())
//           : ListView.builder(
//               itemCount: _apps.length,
//               itemBuilder: (context, index) => _buildAppTile(_apps[index]),
//             ),
//     );
//   }
// }
