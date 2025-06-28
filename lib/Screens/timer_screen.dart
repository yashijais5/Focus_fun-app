import 'package:flutter/material.dart';
import 'dart:async';
import 'package:awesome_notifications/awesome_notifications.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:focus_fun_app/Screens/homepage.dart';

void main() {
  AwesomeNotifications().initialize(
    null,
    [
      NotificationChannel(
        channelKey: 'timer_channel', // Removed duplicate
        channelName: 'Timer Notifications',
        channelDescription: 'Notifications for timer completion',
        importance: NotificationImportance.High,
        enableVibration: true,
        playSound: true,
        enableLights: true,
      ),
    ],
  );
  // Set notification handler for actions
  AwesomeNotifications().setListeners(
    onActionReceivedMethod: (ReceivedAction receivedAction) async {
      if (receivedAction.channelKey == 'timer_channel') {
        final payload = receivedAction.payload;
        if (payload != null && payload['action'] == 'snooze') {
          // Extend timer - This needs to update the running timer
          // Since this is outside the widget, we'll need a global way to update
          // For simplicity, we'll cancel and restart if needed, but this is not ideal
          // Better approach: Use a singleton or state management
          final navigator = Navigator.of(navigatorKey.currentState!.context);
          navigator.push(
            MaterialPageRoute(builder: (context) => TimerScreen()),
          );
        } else {
          // Navigate to Homepage on default tap
          final navigator = Navigator.of(navigatorKey.currentState!.context);
          navigator.pushAndRemoveUntil(
            MaterialPageRoute(builder: (context) => Homepage()),
            (Route<dynamic> route) => false,
          );
        }
      }
      return;
    },
  );
  runApp(const MyApp());
}

// Global key for navigation
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navigatorKey,
      home: TimerScreen(),
    );
  }
}

class TimerScreen extends StatefulWidget {
  const TimerScreen({super.key});

  @override
  _TimerScreenState createState() => _TimerScreenState();
}

class _TimerScreenState extends State<TimerScreen> {
  int _selectedDuration = 30; // Default to 30 seconds
  int _remainingSeconds = 0;
  Timer? _timer;
  bool _isRunning = false;

  final List<int> _durations = [30, 60, 90, 120]; // Default values in seconds

  @override
  void initState() {
    super.initState();
    AwesomeNotifications().isNotificationAllowed().then((isAllowed) {
      if (!isAllowed) {
        AwesomeNotifications().requestPermissionToSendNotifications();
      }
    });
  }

  void startTimer() {
    if (_isRunning) return;

    setState(() {
      _remainingSeconds = _selectedDuration;
      _isRunning = true;
    });

    // Minimize app immediately after starting timer
    minimizeApp();

    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (!mounted) return;
      setState(() {
        if (_remainingSeconds > 0) {
          _remainingSeconds--;
          _updateNotification(); // Update notification with remaining time
        } else {
          _timer?.cancel();
          _isRunning = false;
          _showNotificationAndRedirect();
        }
      });
    });
  }

  Future<void> minimizeApp() async {
    const platform = MethodChannel('app_minimize');
    try {
      await platform.invokeMethod('minimizeApp');
    } on PlatformException catch (e) {
      print('Failed to minimize app: ${e.message}');
    }
  }

  void _updateNotification() {
    AwesomeNotifications().createNotification(
      content: NotificationContent(
        id: 1,
        channelKey: 'timer_channel',
        title: 'Timer Running',
        body: 'Time remaining: $_remainingSeconds seconds',
        actionType: ActionType.Default,
        notificationLayout: NotificationLayout.Default,
        fullScreenIntent: true,
      ),
      actionButtons: [
        NotificationActionButton(
          key: 'snooze',
          label: 'Snooze (5 min)',
          actionType: ActionType.Default,
          isDangerousOption: false,
        ),
      ],
    );
  }

  void _showNotificationAndRedirect() async {
    await AwesomeNotifications().createNotification(
      content: NotificationContent(
        id: 1,
        channelKey: 'timer_channel',
        title: 'Timer Finished!',
        body: 'Your timer of $_selectedDuration seconds is complete.',
        actionType: ActionType.Default,
        notificationLayout: NotificationLayout.Default,
        fullScreenIntent: true,
      ),
      actionButtons: [
        NotificationActionButton(
          key: 'snooze',
          label: 'Snooze (5 min)',
          actionType: ActionType.Default,
          isDangerousOption: false,
        ),
      ],
    );
    // Redirect to Homepage if app is still in foreground
    if (mounted) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => Homepage()),
        (Route<dynamic> route) => false,
      );
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    AwesomeNotifications().cancel(1); // Cancel the notification
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Timer App')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            DropdownButton<int>(
              value: _selectedDuration,
              items: _durations.map((int value) {
                return DropdownMenuItem<int>(
                  value: value,
                  child: Text('$value seconds'),
                );
              }).toList(),
              onChanged: (int? newValue) {
                setState(() {
                  _selectedDuration = newValue!;
                });
              },
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0, 0, 0, 4),
              child: Text(
                'Hello Peter',
                style: GoogleFonts.poppins(
                  color: Colors.black,
                  fontSize: 24,
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            Text(
              'Remaining: $_remainingSeconds seconds',
              style: TextStyle(fontSize: 20),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: _isRunning ? null : startTimer,
              child: Text('Start Timer'),
            ),
          ],
        ),
      ),
    );
  }
}