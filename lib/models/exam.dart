class Exam {
  final String subjectName;
  final DateTime dateTime;
  final List<String> rooms;

  Exam({
    required this.subjectName,
    required this.dateTime,
    required this.rooms,
  });

  bool get isPast => dateTime.isBefore(DateTime.now());

  String get formattedDate =>
      '${dateTime.day.toString().padLeft(2, '0')}.'
      '${dateTime.month.toString().padLeft(2, '0')}.'
      '${dateTime.year}';

  String get formattedTime =>
      '${dateTime.hour.toString().padLeft(2, '0')}:'
      '${dateTime.minute.toString().padLeft(2, '0')}';

  String get weekdayName {
    const days = [
      'Понеделник',
      'Вторник',
      'Среда',
      'Четврток',
      'Петок',
      'Сабота',
      'Недела',
    ];
    return days[dateTime.weekday - 1];
  }
}
