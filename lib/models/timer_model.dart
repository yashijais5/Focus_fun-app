class TimerModel {
  String name;
  Duration duration;
  Duration remaining;
  bool isRunning;

  TimerModel({required this.name, required this.duration})
    : remaining = duration,
      isRunning = false;
}
