class LoveCounter {
  const LoveCounter({
    required this.days,
    required this.hours,
    required this.minutes,
    required this.seconds,
  });

  final int days;
  final int hours;
  final int minutes;
  final int seconds;

  static LoveCounter fromDuration(Duration duration) {
    int totalSeconds = duration.inSeconds;
    if (totalSeconds < 0) {
      totalSeconds = 0;
    }

    int days = totalSeconds ~/ 86400;
    int hours = (totalSeconds % 86400) ~/ 3600;
    int minutes = (totalSeconds % 3600) ~/ 60;
    int seconds = totalSeconds % 60;

    return LoveCounter(
      days: days,
      hours: hours,
      minutes: minutes,
      seconds: seconds,
    );
  }
}
