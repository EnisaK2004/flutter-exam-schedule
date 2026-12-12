
import 'package:flutter/material.dart';
import '../model/exam.dart';
import '../widgets/exam_card.dart';
import 'exam_detail_screen.dart';

final List<Exam> exams = [
  Exam(
    subject: 'Структурно програмирање',
    dateTime: DateTime(2026, 12, 15, 9, 0),
    rooms: ['Лабораторија 1', 'Лабораторија 2'],
  ),
  Exam(
    subject: 'Објектно-ориентирано програмирање',
    dateTime: DateTime(2026, 12, 20, 10, 0),
    rooms: ['Амфитеатар'],
  ),
  Exam(
    subject: 'Алгоритми и податочни структури',
    dateTime: DateTime(2026, 12, 25, 12, 0),
    rooms: ['Лабораторија 2'],
  ),
  Exam(
    subject: 'Дискретна математика',
    dateTime: DateTime(2027, 1, 5, 9, 0),
    rooms: ['Амфитеатар', 'Сала 3'],
  ),
  Exam(
    subject: 'Веб програмирање',
    dateTime: DateTime(2027, 1, 10, 11, 0),
    rooms: ['Лабораторија 1'],
  ),
  Exam(
    subject: 'Бази на податоци',
    dateTime: DateTime(2027, 1, 15, 10, 0),
    rooms: ['Лабораторија 3'],
  ),
  Exam(
    subject: 'Оперативни системи',
    dateTime: DateTime(2027, 1, 20, 9, 0),
    rooms: ['Амфитеатар'],
  ),
  Exam(
    subject: 'Компјутерски мрежи',
    dateTime: DateTime(2027, 1, 25, 12, 0),
    rooms: ['Лабораторија 2', 'Лабораторија 3'],
  ),
  Exam(
    subject: 'Софтверско инженерство',
    dateTime: DateTime(2027, 2, 5, 10, 0),
    rooms: ['Амфитеатар'],
  ),
  Exam(
    subject: 'Вештачка интелигенција',
    dateTime: DateTime(2027, 2, 15, 11, 0),
    rooms: ['Лабораторија 1'],
  ),
];

class ExamListScreen extends StatelessWidget {
  const ExamListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final sortedExams = [...exams]
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Распоред за испити - 233264'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),

      body: ListView.builder(
        itemCount: sortedExams.length,
        itemBuilder: (context, index) {
          final exam = sortedExams[index];

          return ExamCard(
            exam: exam,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ExamDetailScreen(
                    exam: exam,
                  ),
                ),
              );
            },
          );
        },
      ),

      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(18),
        color: Colors.indigo,
        child: Text(
          'Вкупно испити: ${exams.length}',
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
