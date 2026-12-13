import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../screens/exam_details_screen.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;

  const ExamCard({
    super.key,
    required this.exam,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: exam.dateTime.isBefore(DateTime.now())
          ? Colors.grey.shade300
          : Colors.lightBlue.shade50,
      margin: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
        child: InkWell(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ExamDetailsScreen(exam: exam),
              ),
            );
          },
          child: Padding(
            padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              exam.subject,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),

            Row(
              children: [
                const Icon(Icons.calendar_month),
                const SizedBox(width: 8),
                Text(
                  "${exam.dateTime.day}.${exam.dateTime.month}.${exam.dateTime.year}",
                ),
              ],
            ),

            Row(
              children: [
                const Icon(Icons.access_time),
                const SizedBox(width: 8),
                Text(
                  "${exam.dateTime.hour.toString().padLeft(2, '0')}:${exam.dateTime.minute.toString().padLeft(2, '0')}",
                ),
              ],
            ),

            Row(
              children: [
                const Icon(Icons.room),
                const SizedBox(width: 8),
                Text(exam.rooms.join(", ")),
              ],
            ),
          ],
        ),
      ),
    )
    );
  }
}