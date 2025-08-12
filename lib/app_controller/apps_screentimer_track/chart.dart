// import 'package:flutter/material.dart';
// import 'package:installed_apps/app_info.dart';
// import 'package:fl_chart/fl_chart.dart';
// import 'package:intl/intl.dart';
// import 'package:usage_tracker/usage_tracker.dart';

// class AppDetailScreen extends StatefulWidget {
//   final AppInfo app;

//   AppDetailScreen({required this.app});

//   @override
//   _AppDetailScreenState createState() => _AppDetailScreenState();
// }

// class _AppDetailScreenState extends State<AppDetailScreen> {
//   Map<String, Duration> weeklyUsage = {};
//   bool loading = true;

//   @override
//   void initState() {
//     super.initState();
//     loadWeeklyUsage();
//   }

//   Future<void> loadWeeklyUsage() async {
//     try {
//       final now = DateTime.now();
//       final weekStart = now.subtract(Duration(days: now.weekday % 7)); // Sunday as start
//       final weekData = <String, Duration>{};

//       for (int i = 0; i < 7; i++) {
//         final day = weekStart.add(Duration(days: i));
//         final start = DateTime(day.year, day.month, day.day, 0, 0);
//         final end = start.add(Duration(days: 1));

//         final usage = await UsageTracker.getAppUsageDataInRange(start, end);
//         final duration = Duration(milliseconds: usage[widget.app.packageName] ?? 0);
//         weekData[DateFormat.E().format(day)] = duration;
//       }

//       setState(() {
//         weeklyUsage = weekData;
//         loading = false;
//       });
//     } catch (e) {
//       print("Error fetching usage: $e");
//     }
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

//   double _durationToHours(Duration d) => d.inMinutes / 60;

//   @override
//   Widget build(BuildContext context) {
//     final app = widget.app;

//     return Scaffold(
//       appBar: AppBar(
//         title: Text(app.name),
//         backgroundColor: Colors.black87,
//       ),
//       body: loading
//           ? Center(child: CircularProgressIndicator())
//           : Column(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 SizedBox(height: 20),
//                 CircleAvatar(
//                   radius: 40,
//                   backgroundImage: app.icon != null ? MemoryImage(app.icon!) : null,
//                   child: app.icon == null ? Icon(Icons.android, size: 48) : null,
//                 ),
//                 SizedBox(height: 10),
//                 Text(
//                   app.name,
//                   style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
//                 ),
//                 SizedBox(height: 8),
//                 Text(
//                   'Total: ${formatDuration(weeklyUsage.values.fold(Duration.zero, (a, b) => a + b))}',
//                   style: TextStyle(fontSize: 16, color: Colors.black87),
//                 ),
//                 SizedBox(height: 30),
//                 Padding(
//                   padding: const EdgeInsets.symmetric(horizontal: 16.0),
//                   child: AspectRatio(
//                     aspectRatio: 1.4,
//                     child: BarChart(
//                       BarChartData(
//                         alignment: BarChartAlignment.spaceAround,
//                         maxY: 6, // 6 hours max on Y-axis
//                        barTouchData: BarTouchData(
//                        touchTooltipData: BarTouchTooltipData(
//                        //tooltipBackgroundColor: Colors.black87,  // <-- fixed here
//                        getTooltipItem: (group, groupIndex, rod, rodIndex) {
//                         final day = weeklyUsage.keys.elementAt(groupIndex);
//                         final duration = weeklyUsage[day] ?? Duration.zero;
//                           return BarTooltipItem(
//                           '$day\n${formatDuration(duration)}',
//                            TextStyle(color: Colors.white),
//                           );
//                           },
//                          ),
//                          ),

//                         titlesData: FlTitlesData(
//                           leftTitles: AxisTitles(
//                             sideTitles: SideTitles(
//                               showTitles: true,
//                               getTitlesWidget: (value, _) => Text('${value.toInt()}h'),
//                               interval: 1,
//                             ),
//                           ),
//                           bottomTitles: AxisTitles(
//                             sideTitles: SideTitles(
//                               showTitles: true,
//                               getTitlesWidget: (value, _) {
//                                 final index = value.toInt();
//                                 if (index < 0 || index >= weeklyUsage.length) return Text('');
//                                 return Text(weeklyUsage.keys.elementAt(index));
//                               },
//                             ),
//                           ),
//                           topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
//                           rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
//                         ),
//                         borderData: FlBorderData(show: false),
//                         barGroups: weeklyUsage.entries
//                             .toList()
//                             .asMap()
//                             .entries
//                             .map((entry) {
//                               final index = entry.key;
//                               final duration = entry.value.value;
//                               return BarChartGroupData(
//                                 x: index,
//                                 barRods: [
//                                   BarChartRodData(
//                                     toY: _durationToHours(duration),
//                                     color: Colors.deepPurple,
//                                     width: 20,
//                                     borderRadius: BorderRadius.circular(4),
//                                   )
//                                 ],
//                               );
//                             })
//                             .toList(),
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//     );
//   }
// }



import 'dart:async';
import 'package:flutter/material.dart';
import 'package:installed_apps/app_info.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';
import 'package:app_usage/app_usage.dart';

class AppDetailScreen extends StatefulWidget {
  final AppInfo app;

  AppDetailScreen({required this.app});

  @override
  _AppDetailScreenState createState() => _AppDetailScreenState();
}

class _AppDetailScreenState extends State<AppDetailScreen> {
  Map<String, Duration> weeklyUsage = {};
  bool loading = true;

  @override
  void initState() {
    super.initState();
    loadWeeklyUsage();
  }

  Future<void> loadWeeklyUsage() async {
    try {
      final now = DateTime.now();
      final weekStart = now.subtract(Duration(days: now.weekday % 7));
      final weekData = <String, Duration>{};

      for (int i = 0; i < 7; i++) {
        final day = weekStart.add(Duration(days: i));
        final start = DateTime(day.year, day.month, day.day);
        final end = start.add(Duration(days: 1));

        final usageList = await AppUsage().getAppUsage(start, end);
        Duration appDuration = Duration.zero;
        for (final usage in usageList) {
          if (usage.packageName == widget.app.packageName) {
            appDuration = usage.usage;
            break;
          }
        }
        weekData[DateFormat.E().format(day)] = appDuration;
      }

      setState(() {
        weeklyUsage = weekData;
        loading = false;
      });
    } catch (e) {
      print("Error fetching usage: $e");
    }
  }

  String formatDuration(Duration d) {
    if (d.inHours > 0) {
      return '${d.inHours}h ${d.inMinutes % 60}m';
    } else if (d.inMinutes > 0) {
      return '${d.inMinutes}m';
    } else if (d.inSeconds > 0) {
      return '${d.inSeconds}s';
    } else {
      return '0s';
    }
  }

  double _durationToHours(Duration d) => d.inMinutes / 60;

  @override
  Widget build(BuildContext context) {
    final app = widget.app;

    return Scaffold(
      appBar: AppBar(
        title: Text(app.name ?? 'App Details'),
        backgroundColor: Colors.black87,
      ),
      body: loading
          ? Center(child: CircularProgressIndicator())
          : Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: 20),
                CircleAvatar(
                  radius: 40,
                  backgroundImage: app.icon != null ? MemoryImage(app.icon!) : null,
                  child: app.icon == null ? Icon(Icons.android, size: 48) : null,
                ),
                SizedBox(height: 10),
                Text(
                  app.name ?? 'Unknown App',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),
                Text(
                  'Total: ${formatDuration(weeklyUsage.values.fold(Duration.zero, (a, b) => a + b))}',
                  style: TextStyle(fontSize: 16, color: Colors.black87),
                ),
                SizedBox(height: 30),

                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: AspectRatio(
                    aspectRatio: 1.4,
                    child: BarChart(
                      BarChartData(
                        alignment: BarChartAlignment.spaceAround,
                        maxY: 6,
                        barTouchData: BarTouchData(
                          touchTooltipData: BarTouchTooltipData(
                            getTooltipItem: (group, groupIndex, rod, rodIndex) {
                              final day = weeklyUsage.keys.elementAt(groupIndex);
                              final duration = weeklyUsage[day] ?? Duration.zero;
                              return BarTooltipItem(
                                '$day\n${formatDuration(duration)}',
                                TextStyle(color: Colors.white),
                              );
                            },
                          ),
                        ),
                        titlesData: FlTitlesData(
                          leftTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              getTitlesWidget: (value, _) => Text('${value.toInt()}h'),
                              interval: 1,
                            ),
                          ),
                          bottomTitles: AxisTitles(
                            sideTitles: SideTitles(
                              showTitles: true,
                              getTitlesWidget: (value, _) {
                                final index = value.toInt();
                                if (index < 0 || index >= weeklyUsage.length) return Text('');
                                return Text(weeklyUsage.keys.elementAt(index));
                              },
                            ),
                          ),
                          topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                          rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                        ),
                        borderData: FlBorderData(show: false),
                        barGroups: weeklyUsage.entries
                            .toList()
                            .asMap()
                            .entries
                            .map((entry) {
                              final index = entry.key;
                              final duration = entry.value.value;
                              return BarChartGroupData(
                                x: index,
                                barRods: [
                                  BarChartRodData(
                                    toY: _durationToHours(duration),
                                    color: Colors.deepPurple,
                                    width: 20,
                                    borderRadius: BorderRadius.circular(4),
                                  )
                                ],
                              );
                            })
                            .toList(),
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 20),
              ],
            ),
    );
  }
}
