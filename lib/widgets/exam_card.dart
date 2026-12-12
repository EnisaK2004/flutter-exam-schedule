
import 'package:flutter/material.dart';
import '../model/exam.dart';

class ExamCard extends StatelessWidget {
  final Exam exam;
  final VoidCallback onTap;

  const ExamCard({
    super.key,
    required this.exam,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isPast = exam.dateTime.isBefore(DateTime.now());

    return Card(
      color: isPast ? Colors.grey.shade200 : Colors.indigo.shade50,
      elevation: 3,
      margin: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 6,
      ),
      child: ListTile(
        leading: Icon(
          Icons.menu_book,
          color: isPast ? Colors.grey : Colors.indigo,
          size: 30,
        ),
        title: Text(
          exam.subject,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(
          '${exam.dateTime.day.toString().padLeft(2, '0')}.'
          '${exam.dateTime.month.toString().padLeft(2, '0')}.'
          '${exam.dateTime.year} '
          '${exam.dateTime.hour.toString().padLeft(2, '0')}:'
          '${exam.dateTime.minute.toString().padLeft(2, '0')}',
        ),
        trailing: const Icon(Icons.arrow_forward_ios),
        onTap: onTap,
      ),
    );
  }
}
