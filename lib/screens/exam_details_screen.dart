import 'package:flutter/material.dart';
import '../models/exam.dart';

class ExamDetailsScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailsScreen({
    super.key,
    required this.exam,
  });

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final difference = exam.dateTime.difference(now);
    return Scaffold(
      appBar: AppBar(
        title: Text(exam.subject),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              exam.subject,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            Text(
              "Датум: ${exam.dateTime.day}.${exam.dateTime.month}.${exam.dateTime.year}",
            ),

            const SizedBox(height: 10),

            Text(
              "Време: ${exam.dateTime.hour.toString().padLeft(2, '0')}:${exam.dateTime.minute.toString().padLeft(2, '0')}",
            ),

            const SizedBox(height: 10),

            Text(
              "Простории: ${exam.rooms.join(", ")}",
            ),

            const SizedBox(height: 20),

            Text(
              difference.isNegative
                  ? "Испитот е завршен"
                  : "Преостанато време: ${difference.inDays} дена, ${difference.inHours % 24} часа",
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ]
        ),
      ),
    );
  }
}