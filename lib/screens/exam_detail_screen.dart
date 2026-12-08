import 'package:material_ui/material_ui.dart';

import '../models/exam.dart';
import '../widgets/exam_info_card.dart';
import '../widgets/time_left_card.dart';

class ExamDetailScreen extends StatelessWidget {
  const ExamDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final exam = ModalRoute.of(context)!.settings.arguments as Exam;
    final MaterialColor color = exam.isPast ? Colors.grey : Colors.indigo;

    return Scaffold(
      backgroundColor: color.shade50,
      appBar: AppBar(
        title: const Text('Детали за испит'),
        backgroundColor: color,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 8),
            CircleAvatar(
              radius: 40,
              backgroundColor: color,
              foregroundColor: Colors.white,
              child: Icon(exam.isPast ? Icons.check : Icons.school, size: 40),
            ),
            const SizedBox(height: 12),
            Text(
              exam.subjectName,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: color.shade900,
              ),
            ),
            const SizedBox(height: 20),
            TimeLeftCard(dateTime: exam.dateTime),
            const SizedBox(height: 20),
            ExamInfoCard(exam: exam),
          ],
        ),
      ),
    );
  }
}
