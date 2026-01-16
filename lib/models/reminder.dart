class Reminder {
  final String title;
  final DateTime? time;
  final String? locationName; // Placeholder for location
  bool isDone;

  Reminder({
    required this.title,
    this.time,
    this.locationName,
    this.isDone = false,
  });
}