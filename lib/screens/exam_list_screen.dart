import 'package:flutter/material.dart';
import '../data/exam_data.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';
import 'exam_detail_screen.dart';

class ExamListScreen extends StatelessWidget {
  const ExamListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Exam> sortedExams = List<Exam>.from(exams);

    sortedExams.sort(
      (a, b) => a.dateTime.compareTo(b.dateTime),
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Распоред за испити - 221237',
        ),
        backgroundColor: Colors.blue.shade100,
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: sortedExams.length,
              itemBuilder: (context, index) {
                final exam = sortedExams[index];

                return ExamCard(
                  exam: exam,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            ExamDetailScreen(exam: exam),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          SafeArea(
            top: false,
            child: Container(
              padding: const EdgeInsets.all(16),
              child: Chip(
                avatar: const Icon(Icons.assignment),
                label: Text(
                  'Вкупно испити: ${sortedExams.length}',
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                backgroundColor: Colors.blue.shade100,
              ),
            ),
          ),
        ],
      ),
    );
  }
}