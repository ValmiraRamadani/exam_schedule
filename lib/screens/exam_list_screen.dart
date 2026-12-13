import 'package:flutter/material.dart';
import '../data/exam_data.dart';
import '../widgets/exam_card.dart';

class ExamListScreen extends StatelessWidget {
  const ExamListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sortedExams = [...exams];

    sortedExams.sort((a, b) {
      return a.dateTime.compareTo(b.dateTime);
    });

    return Scaffold(
      appBar: AppBar(
        title: const Text("Распоред за испити - 221111"),
        centerTitle: true,
      ),

      body: ListView.builder(
        itemCount: sortedExams.length,
        itemBuilder: (context, index) {
          final exam = sortedExams[index];

          return ExamCard(exam: exam);
        },
      ),

      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(16),
        color: Colors.blue,
        child: Text(
          "Вкупно испити: ${exams.length}",
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}