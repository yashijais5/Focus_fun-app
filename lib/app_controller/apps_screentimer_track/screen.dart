/*import 'dart:convert';
import 'dart:typed_data';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:installed_apps/installed_apps.dart';
import 'package:installed_apps/app_info.dart';
import 'package:myapp/chart.dart';
import 'package:usage_tracker/usage_tracker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:fl_chart/fl_chart.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        home: UsageScreen(),
      );
}

class UsageScreen extends StatefulWidget {
  @override
  _UsageScreenState createState() => _UsageScreenState();
}

class _UsageScreenState extends State<UsageScreen> with WidgetsBindingObserver {
  Map<String, int> usageData = {};
  Map<String, AppInfo> installedAppDetails = {};
  bool loading = true;
  String searchQuery = "";

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _loadAppUsage();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _loadAppUsage();
    }
  }

  Future<void> _loadAppUsage() async {
    setState(() {
      loading = true;
    });

    final hasPermission = await UsageTracker.hasPermission();
    if (!hasPermission) {
      await UsageTracker.requestPermission();
      return;
    }

    try {
      final now = DateTime.now();
      final start = now.subtract(Duration(hours: 24));

      // Timeout mechanism to limit data loading to 5 seconds
      final usage = await Future.any([
        UsageTracker.getAppUsageDataInRange(start, now),
        Future.delayed(Duration(seconds: 5), () => throw TimeoutException('Data loading timeout'))
      ]);

      final installedApps = await InstalledApps.getInstalledApps(true, true);
      final installedMap = {
        for (final app in installedApps) app.packageName: app
      };

      setState(() {
        usageData = usage;
        installedAppDetails = installedMap;
        loading = false;
      });
    } catch (e) {
      setState(() {
        loading = false;
      });
      if (e is TimeoutException) {
        showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: Text('Timeout'),
              content: Text('The data is taking too long to load. Please try again later.'),
              actions: <Widget>[
                TextButton(
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                  child: Text('OK'),
                ),
              ],
            );
          },
        );
      }
    }
  }

  Widget buildIcon(AppInfo app) {
  if (app.icon != null && app.icon!.isNotEmpty) {
    try {
      final bytes = base64Decode(app.icon! as String);
      return ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: Image.memory(
          bytes,
          width: 40,
          height: 40,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) {
            print('Failed to display icon for ${app.name}');
            return Icon(Icons.android, size: 40);
          },
        ),
      );
    } catch (e) {
      print('Error decoding icon for ${app.name}: $e');
      return Icon(Icons.android, size: 40);
    }
  } else {
    print('No icon found for ${app.name}');
    return Icon(Icons.android, size: 40);
  }
}


  Future<void> _saveAppUsageTime(String packageName, int usageTime) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(packageName, usageTime);
  }

  @override
  Widget build(BuildContext context) {
    final usedApps = usageData.entries
        .where((entry) =>
            installedAppDetails.containsKey(entry.key) &&
            entry.value > 0 &&
            installedAppDetails[entry.key]!.name
                .toLowerCase()
                .contains(searchQuery.toLowerCase()))
        .toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    return Scaffold(
      appBar: AppBar(
        title: Text("Used Apps (Last 24h)"),
        backgroundColor: Colors.blueAccent,
      ),
      body: loading
          ? Center(child: CircularProgressIndicator())
          : Column(
              children: [
                Padding(
                  padding: EdgeInsets.all(8.0),
                  child: TextField(
                    onChanged: (query) {
                      setState(() {
                        searchQuery = query;
                      });
                    },
                    decoration: InputDecoration(
                      hintText: 'Search apps...',
                      prefixIcon: Icon(Icons.search),
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: _loadAppUsage,
                    child: ListView.builder(
                      itemCount: usedApps.length,
                      itemBuilder: (context, index) {
                        final entry = usedApps[index];
                        final app = installedAppDetails[entry.key]!;
                        final minutes =
                            (entry.value / 1000 / 60).toStringAsFixed(1);

                        return GestureDetector(
                          onTap: () {
                            _saveAppUsageTime(entry.key, entry.value);
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => AppDetailScreen(
                                  app: app,
                                  usageTime: entry.value,
                                ),
                              ),
                            );
                          },
                          child: Container(
                            margin: EdgeInsets.symmetric(
                                vertical: 8.0, horizontal: 10.0),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.grey.withOpacity(0.4),
                                  spreadRadius: 1,
                                  blurRadius: 5,
                                  offset: Offset(0, 3),
                                ),
                              ],
                            ),
                            child: ListTile(
                              contentPadding: EdgeInsets.all(12.0),
                              leading: buildIcon(app),
                              title: Text(
                                app.name,
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  shadows: [
                                    Shadow(
                                      blurRadius: 3.0,
                                      color: Colors.black.withOpacity(0.2),
                                      offset: Offset(1.0, 1.0),
                                    ),
                                  ],
                                ),
                              ),
                              trailing: Text('$minutes min'),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}*/


// import 'dart:async';

// import 'package:flutter/material.dart';
// import 'package:installed_apps/installed_apps.dart';
// import 'package:installed_apps/app_info.dart';
// import 'chart.dart' ;


// import 'package:usage_tracker/usage_tracker.dart';



// class InstalledAppsList extends StatefulWidget {
//   @override
//   _InstalledAppsListState createState() => _InstalledAppsListState();
// }

// class _InstalledAppsListState extends State<InstalledAppsList> {
//   List<AppInfo> allApps = [];
//   Map<String, Duration> usageMap = {};
//   List<AppInfo> displayedApps = [];
//   bool loading = true;
//   bool permissionGranted = false;
//   TextEditingController searchController = TextEditingController();
//   Timer? usageRefreshTimer;

//   @override
//   void initState() {
//     super.initState();
//     requestPermissionAndLoadApps();
//     searchController.addListener(_filterApps);

//     // Refresh usage stats every 30 seconds
//     usageRefreshTimer = Timer.periodic(Duration(seconds: 30), (_) {
//       if (permissionGranted) {
//         updateUsageOnly();
//       }
//     });
//   }

//   @override
//   void dispose() {
//     usageRefreshTimer?.cancel();
//     searchController.dispose();
//     super.dispose();
//   }

//   Future<void> requestPermissionAndLoadApps() async {
//     permissionGranted = await UsageTracker.hasPermission();

//     if (!permissionGranted) {
//       await UsageTracker.requestPermission();
//       await Future.delayed(Duration(seconds: 2));
//       permissionGranted = await UsageTracker.hasPermission();
//     }

//     await Future.delayed(Duration(seconds: 2));
//     await loadAppsAndUsage();
//   }

//   Future<void> loadAppsAndUsage() async {
//     allApps = await InstalledApps.getInstalledApps(true, true);


    
//     displayedApps = allApps;
//     await updateUsageOnly(); // loads usage & filters displayed apps
//     setState(() {
//       loading = false;
//     });
//   }

//   Future<void> updateUsageOnly() async {
//     try {
//       DateTime endDate = DateTime.now();
//       DateTime startDate = endDate.subtract(Duration(hours: 24));

//       final rawUsage = await UsageTracker.getAppUsageDataInRange(startDate, endDate);

//       Map<String, Duration> usageMapTemp = {};
//       rawUsage.forEach((package, milliseconds) {
//         if (milliseconds > 0) {
//           usageMapTemp[package] = Duration(milliseconds: milliseconds);
//         }
//       });

//       // Filter only used apps and sort by usage descending
//       List<AppInfo> usedApps = allApps.where((app) => usageMapTemp.containsKey(app.packageName)).toList();

//       usedApps.sort((a, b) {
//         final aUsage = usageMapTemp[a.packageName] ?? Duration.zero;
//         final bUsage = usageMapTemp[b.packageName] ?? Duration.zero;
//         return bUsage.compareTo(aUsage);
//       });

//       setState(() {
//         usageMap = usageMapTemp;
//         displayedApps = _applySearchFilter(usedApps);
//       });
//     } catch (e) {
//       print('Failed to update usage: $e');
//     }
//   }

//   List<AppInfo> _applySearchFilter(List<AppInfo> apps) {
//     final query = searchController.text.toLowerCase();

//     return apps.where((app) {
//       final name = (app.name ).toLowerCase();
//       final package = (app.packageName ).toLowerCase();
//       return name.contains(query) || package.contains(query);
//     }).toList();
//   }

//   void _filterApps() {
//     final query = searchController.text.toLowerCase();
//     final filtered = allApps
//         .where((app) =>
//             usageMap.containsKey(app.packageName) &&
//             ((app.name ).toLowerCase().contains(query) ||
//                 (app.packageName ).toLowerCase().contains(query)))
//         .toList();

//     filtered.sort((a, b) {
//       final aUsage = usageMap[a.packageName] ?? Duration.zero;
//       final bUsage = usageMap[b.packageName] ?? Duration.zero;
//       return bUsage.compareTo(aUsage);
//     });

//     setState(() {
//       displayedApps = filtered;
//     });
//   }

//   String formatDuration(Duration d) {
//     if (d.inHours > 0) {
//       return '${d.inHours}h ${d.inMinutes % 60}m';
//     } else if (d.inMinutes > 0) {
//       return '${d.inMinutes}m';
//     } else if (d.inSeconds > 0) {
//       return '${d.inSeconds}s';
//     } else {
//       return '0s';
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text('Installed Apps with Usage & Search'),
//         backgroundColor: Colors.black87,
//       ),
//       body: Column(
//         children: [
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: TextField(
//               controller: searchController,
//               decoration: InputDecoration(
//                 hintText: 'Search apps...',
//                 prefixIcon: Icon(Icons.search),
//                 border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
//               ),
//             ),
//           ),
//           Expanded(
//             child: loading
//                 ? Center(child: CircularProgressIndicator())
//                 : displayedApps.isEmpty
//                     ? Center(child: Text('No used apps found'))
//                     : ListView.builder(
//                         itemCount: displayedApps.length,
//                         itemBuilder: (context, index) {
//                           final app = displayedApps[index];
//                           final usage = usageMap[app.packageName] ?? Duration.zero;

//                           return Padding(
//                             padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//                             child: Container(
//                               decoration: BoxDecoration(
//                                 border: Border.all(color: Colors.black),
//                                 borderRadius: BorderRadius.circular(12),
//                                 color: Colors.white,
//                                 boxShadow: [
//                                   BoxShadow(
//                                     color: Colors.black.withOpacity(0.1),
//                                     blurRadius: 4,
//                                     offset: Offset(2, 2),
//                                   ),
//                                 ],
//                               ),
//                              child: ListTile(
//                                onTap: () {
//                               Navigator.push(
//                              context,
//                               MaterialPageRoute(
//                               builder: (_) => AppDetailScreen(app: app, ),
//                                ),
                            
//                                 );
//                                  },
//                                 leading: Container(
//                                   width: 48,
//                                   height: 48,
//                                   decoration: BoxDecoration(
//                                     boxShadow: [
//                                       BoxShadow(
//                                         color: Colors.black.withOpacity(0.25),
//                                         blurRadius: 4,
//                                         offset: Offset(1, 1),
//                                       )
//                                     ],
//                                   ),
//                                   child: app.icon != null
//                                       ? Image.memory(app.icon!, fit: BoxFit.contain)
//                                       : Icon(Icons.android, size: 40),
//                                 ),
//                                 title: Container(
//                                   decoration: BoxDecoration(
//                                     boxShadow: [
//                                       BoxShadow(
//                                         color: Colors.black.withOpacity(0.15),
//                                         blurRadius: 6,
//                                         offset: Offset(2, 2),
//                                       )
//                                     ],
//                                   ),
//                                   child: Text(
//                                     app.name,
//                                     style: TextStyle(fontWeight: FontWeight.w600),
//                                   ),
//                                 ),
//                                 trailing: Container(
//                                   padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
//                                   decoration: BoxDecoration(
//                                     color: Colors.black87,
//                                     borderRadius: BorderRadius.circular(8),
//                                   ),
//                                   child: Text(
//                                     formatDuration(usage),
//                                     style: TextStyle(
//                                         color: Colors.white,
//                                         fontWeight: FontWeight.normal,
//                                         fontSize: 12),
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           );
//                         },
//                       ),
//           ),
//         ],
//       ),
//     );
//   }
// }


import 'dart:async';
import 'package:flutter/material.dart';
import 'package:installed_apps/installed_apps.dart';
import 'package:installed_apps/app_info.dart';
import 'package:app_usage/app_usage.dart';
import 'package:android_intent_plus/android_intent.dart';
import 'chart.dart'; // replace with your AppDetailScreen

class InstalledAppsList extends StatefulWidget {
  @override
  _InstalledAppsListState createState() => _InstalledAppsListState();
}

class _InstalledAppsListState extends State<InstalledAppsList> with WidgetsBindingObserver {
  Map<String, AppInfo> appInfoMap = {};
  Map<String, Duration> usageMap = {};
  bool loading = true;
  TextEditingController searchController = TextEditingController();
  late AppUsage appUsageInstance;
  Timer? midnightTimer;

  final List<String> alwaysIncludePackages = [
    'com.google.android.youtube',
    'com.android.chrome',
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    appUsageInstance = AppUsage();
    initTracking();
    searchController.addListener(_filterApps);
    _scheduleMidnightReset();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    midnightTimer?.cancel();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      fetchAppUsage();
    }
  }

  Future<void> initTracking() async {
    try {
      DateTime now = DateTime.now();
      await appUsageInstance.getAppUsage(now.subtract(Duration(minutes: 1)), now);
    } catch (e) {
      await showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: Text('Permission Required'),
          content: Text('This app needs Usage Access permission to track app usage. Please enable it in settings.'),
          actions: [
            TextButton(
              onPressed: () {
                AndroidIntent intent = AndroidIntent(action: 'android.settings.USAGE_ACCESS_SETTINGS');
                intent.launch();
                Navigator.of(context).pop();
              },
              child: Text('Open Settings'),
            )
          ],
        ),
      );
      return;
    }

    await loadInstalledApps();
    await fetchAppUsage();
  }

  Future<void> loadInstalledApps() async {
    List<AppInfo> apps = await InstalledApps.getInstalledApps(true, true);
    for (var app in apps) {
      appInfoMap[app.packageName] = app;
    }

    for (String pkg in alwaysIncludePackages) {
      if (!appInfoMap.containsKey(pkg)) {
        try {
          AppInfo? specialApp = await InstalledApps.getAppInfo(pkg, null);
          if (specialApp != null) {
            appInfoMap[pkg] = specialApp;
          }
        } catch (e) {
          print('Error fetching special app $pkg: $e');
        }
      }
    }

    setState(() {});
  }

  Future<void> fetchAppUsage() async {
    try {
      DateTime now = DateTime.now();
      DateTime start = DateTime(now.year, now.month, now.day); // 12:00 AM today
      DateTime end = start.add(Duration(days: 1)); // next 12:00 AM

      List<AppUsageInfo> usageList = await appUsageInstance.getAppUsage(start, end);

      Map<String, Duration> tempUsage = {};
      for (var usage in usageList) {
        tempUsage[usage.packageName] = usage.usage;
      }

      for (var pkg in alwaysIncludePackages) {
        if (!tempUsage.containsKey(pkg)) {
          tempUsage[pkg] = Duration.zero;
        }
      }

      setState(() {
        usageMap = tempUsage;
        loading = false;
      });
    } catch (e) {
      print('Error fetching usage: $e');
    }
  }

  void _scheduleMidnightReset() {
    DateTime now = DateTime.now();
    DateTime nextMidnight = DateTime(now.year, now.month, now.day).add(Duration(days: 1));
    Duration timeUntilMidnight = nextMidnight.difference(now);

    midnightTimer = Timer(timeUntilMidnight, () async {
      await fetchAppUsage(); // Refresh usage at midnight
      _scheduleMidnightReset(); // Reschedule next reset
    });
  }

  String formatDuration(Duration d) {
    if (d.inHours > 0) return '${d.inHours}h ${d.inMinutes % 60}m';
    if (d.inMinutes > 0) return '${d.inMinutes}m';
    return '${d.inSeconds}s';
  }

  void _filterApps() => setState(() {});

  void _openAppDetail(AppInfo app, Duration usage) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => AppDetailScreen(app: app), // replace with your screen
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final packages = {...usageMap.keys, ...alwaysIncludePackages}.toList();
    packages.sort((a, b) => (usageMap[b] ?? Duration.zero).compareTo(usageMap[a] ?? Duration.zero));

    final filtered = packages.where((pkg) {
      final app = appInfoMap[pkg];
      final query = searchController.text.toLowerCase();
      return app != null && (app.name?.toLowerCase().contains(query) ?? false);
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('Apps Screen Timer '),
        backgroundColor: Colors.black87,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: 'Search apps...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ),
          Expanded(
            child: loading
                ? Center(child: CircularProgressIndicator())
                : filtered.isEmpty
                    ? Center(child: Text('No app usage data'))
                    : ListView.builder(
                        itemCount: filtered.length,
                        itemBuilder: (context, index) {
                          final pkg = filtered[index];
                          final app = appInfoMap[pkg];
                          final usage = usageMap[pkg] ?? Duration.zero;

                          return GestureDetector(
                            onTap: () => _openAppDetail(app!, usage),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                              child: Container(
                                decoration: BoxDecoration(
                                  color: Colors.white,
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.grey.withOpacity(0.3),
                                      spreadRadius: 2,
                                      blurRadius: 5,
                                      offset: Offset(0, 3),
                                    ),
                                  ],
                                ),
                                child: ListTile(
                                  leading: Container(
                                    width: 48,
                                    height: 48,
                                    decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Colors.grey[200],
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.2),
                                          blurRadius: 4,
                                          offset: Offset(2, 2),
                                        ),
                                      ],
                                    ),
                                    child: app?.icon != null
                                        ? ClipOval(child: Image.memory(app!.icon!, fit: BoxFit.contain))
                                        : Icon(Icons.android),
                                  ),
                                  title: Text(
                                    app?.name ?? pkg,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      shadows: [
                                        Shadow(
                                          offset: Offset(1.0, 1.0),
                                          blurRadius: 1.0,
                                          color: Colors.black26,
                                        ),
                                      ],
                                    ),
                                  ),
                                  trailing: Text(formatDuration(usage)),
                                ),
                              ),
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
