import 'package:flutter/material.dart';
import '../models/exam.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailScreen({
    super.key,
    required this.exam,
  });

  @override
  Widget build(BuildContext context) {
    final Duration difference =
        exam.dateTime.difference(DateTime.now());

    final bool isPast = difference.isNegative;

    final Duration duration = difference.abs();

    final int days = duration.inDays;
    final int hours = duration.inHours.remainder(24);

    final String date =
        '${exam.dateTime.day}.${exam.dateTime.month}.${exam.dateTime.year}';

    final String time =
        '${exam.dateTime.hour.toString().padLeft(2, '0')}:'
        '${exam.dateTime.minute.toString().padLeft(2, '0')}';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Детали за испит'),
        backgroundColor: Colors.blue.shade100,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          elevation: 3,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  exam.subject,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Divider(height: 30),
                ListTile(
                  leading: const Icon(Icons.calendar_today),
                  title: const Text('Датум'),
                  subtitle: Text(date),
                ),
                ListTile(
                  leading: const Icon(Icons.access_time),
                  title: const Text('Време'),
                  subtitle: Text(time),
                ),
                ListTile(
                  leading: const Icon(Icons.meeting_room),
                  title: const Text('Простории'),
                  subtitle: Text(exam.rooms.join(', ')),
                ),
                const Divider(height: 30),
                Center(
                  child: Text(
                    isPast
                        ? 'Испитот помина пред:'
                        : 'Преостанато време:',
                    style: const TextStyle(fontSize: 18),
                  ),
                ),
                const SizedBox(height: 10),
                Center(
                  child: Text(
                    '$days дена, $hours часа',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: isPast ? Colors.grey : Colors.green,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}