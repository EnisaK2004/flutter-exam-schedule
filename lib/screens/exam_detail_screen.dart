
import 'package:flutter/material.dart';
import '../model/exam.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailScreen({
    super.key,
    required this.exam,
  });

  String getRemainingTime() {
    final now = DateTime.now();
    final difference = exam.dateTime.difference(now);

    if (difference.isNegative) {
      return 'Испитот е завршен';
    }

    final days = difference.inDays;
    final hours = difference.inHours % 24;

    return '$days дена, $hours часа';
  }

  String formatDate(DateTime date) {
    return '${date.day.toString().padLeft(2, '0')}.'
        '${date.month.toString().padLeft(2, '0')}.'
        '${date.year}';
  }

  String formatTime(DateTime date) {
    return '${date.hour.toString().padLeft(2, '0')}:'
        '${date.minute.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Детали за испит'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Icon(
                Icons.menu_book,
                size: 70,
                color: Colors.indigo,
              ),
            ),

            const SizedBox(height: 20),

            Center(
              child: Text(
                exam.subject,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              'Информации за испитот',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            ListTile(
              leading: const Icon(
                Icons.calendar_month,
                color: Colors.indigo,
              ),
              title: const Text('Датум'),
              subtitle: Text(formatDate(exam.dateTime)),
            ),

            ListTile(
              leading: const Icon(
                Icons.access_time,
                color: Colors.indigo,
              ),
              title: const Text('Време'),
              subtitle: Text(formatTime(exam.dateTime)),
            ),

            ListTile(
              leading: const Icon(
                Icons.room,
                color: Colors.indigo,
              ),
              title: const Text('Простории'),
              subtitle: Text(exam.rooms.join(', ')),
            ),

            const SizedBox(height: 25),

            Card(
              color: Colors.indigo.shade50,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Icon(
                      Icons.hourglass_bottom,
                      color: Colors.indigo,
                      size: 40,
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Преостанато време',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      getRemainingTime(),
                      style: const TextStyle(
                        fontSize: 22,
                        color: Colors.indigo,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
