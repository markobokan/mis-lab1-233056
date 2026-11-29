
import 'package:material_ui/material_ui.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';
import 'exam_detail_screen.dart';

class ExamListScreen extends StatelessWidget {
  ExamListScreen({super.key});

  final List<Exam> exams = [
    Exam(
      subject: 'Напредно програмирање',
      dateTime: DateTime(2026, 12, 10, 10, 0),
      rooms: ['Лабораторија 1', 'Лабораторија 2'],
    ),
    Exam(
      subject: 'Бази на податоци',
      dateTime: DateTime(2026, 12, 12, 12, 0),
      rooms: ['Амфитеатар 1'],
    ),
    Exam(
      subject: 'Веб програмирање',
      dateTime: DateTime(2026, 12, 15, 9, 0),
      rooms: ['Лабораторија 3'],
    ),
    Exam(
      subject: 'Оперативни системи',
      dateTime: DateTime(2026, 12, 18, 11, 0),
      rooms: ['Амфитеатар 2'],
    ),
    Exam(
      subject: 'Софтверско тестирање',
      dateTime: DateTime(2026, 12, 20, 10, 0),
      rooms: ['Лабораторија 1'],
    ),
    Exam(
      subject: 'Математика',
      dateTime: DateTime(2026, 12, 22, 12, 0),
      rooms: ['Амфитеатар 1', 'Амфитеатар 2'],
    ),
    Exam(
      subject: 'Алгоритми и податочни структури',
      dateTime: DateTime(2026, 12, 25, 9, 0),
      rooms: ['Лабораторија 2'],
    ),
    Exam(
      subject: 'Компјутерски мрежи',
      dateTime: DateTime(2026, 12, 28, 11, 0),
      rooms: ['Амфитеатар 3'],
    ),
    Exam(
      subject: 'Вовед во наука за податоци',
      dateTime: DateTime(2027, 1, 5, 10, 0),
      rooms: ['Лабораторија 3'],
    ),
    Exam(
      subject: 'Информациски системи',
      dateTime: DateTime(2027, 1, 10, 12, 0),
      rooms: ['Амфитеатар 2'],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final sortedExams = [...exams]
      ..sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Распоред за испити - 233056'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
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
          Padding(
            padding: const EdgeInsets.all(16),
            child: Chip(
              avatar: const Icon(Icons.school),
              label: Text('Вкупно испити: ${sortedExams.length}'),
            ),
          ),
        ],
      ),
    );
  }
}
