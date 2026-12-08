import 'package:material_ui/material_ui.dart';

class TimeLeftCard extends StatelessWidget {
  final DateTime dateTime;

  const TimeLeftCard({super.key, required this.dateTime});

  @override
  Widget build(BuildContext context) {
    final Duration difference = dateTime.difference(DateTime.now());
    final bool isPast = difference.isNegative;
    final Duration absolute = difference.abs();

    final int days = absolute.inDays;
    final int hours = absolute.inHours % 24;

    final String timeText =
        '$days ${_plural(days, 'ден', 'дена')}, '
        '$hours ${_plural(hours, 'час', 'часа')}';

    final MaterialColor color = isPast ? Colors.grey : Colors.indigo;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: 0.3),
            blurRadius: 10,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        children: [
          Icon(
            isPast ? Icons.event_available : Icons.hourglass_bottom,
            color: Colors.white,
            size: 36,
          ),
          const SizedBox(height: 8),
          Text(
            isPast ? 'Испитот се одржа пред' : 'Преостанато време до испитот',
            style: const TextStyle(color: Colors.white70, fontSize: 16),
          ),
          const SizedBox(height: 4),
          Text(
            timeText,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  String _plural(int n, String one, String many) {
    return (n % 10 == 1 && n % 100 != 11) ? one : many;
  }
}
