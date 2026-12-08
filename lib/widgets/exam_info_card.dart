import 'package:material_ui/material_ui.dart';

import '../models/exam.dart';

class ExamInfoCard extends StatelessWidget {
  final Exam exam;

  const ExamInfoCard({super.key, required this.exam});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 20,
            spreadRadius: 3,
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Информации',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          _infoRow(Icons.menu_book, 'Предмет', exam.subjectName),
          _infoRow(Icons.calendar_today, 'Датум', exam.formattedDate),
          _infoRow(Icons.today, 'Ден', exam.weekdayName),
          _infoRow(Icons.access_time, 'Време', exam.formattedTime),
          _infoRow(
            Icons.info_outline,
            'Статус',
            exam.isPast ? 'Поминат' : 'Претстои',
          ),
          const Divider(height: 30),
          Row(
            children: [
              const Icon(Icons.meeting_room, color: Colors.indigo),
              const SizedBox(width: 12),
              Text(
                exam.rooms.length == 1 ? 'Просторија' : 'Простории',
                style: const TextStyle(color: Colors.grey, fontSize: 16),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 10,
            runSpacing: 6,
            children: exam.rooms
                .map(
                  (room) => Chip(
                    avatar: const Icon(Icons.location_on, size: 18),
                    label: Text(room),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: Colors.indigo),
          const SizedBox(width: 12),
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 16)),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }
}
