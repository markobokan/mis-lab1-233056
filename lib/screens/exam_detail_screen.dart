
import 'package:material_ui/material_ui.dart';
import '../models/exam.dart';

class ExamDetailScreen extends StatelessWidget {
  final Exam exam;

  const ExamDetailScreen({
    super.key,
    required this.exam,
  });

  @override
  Widget build(BuildContext context) {
    final difference = exam.dateTime.difference(DateTime.now());

    final countdown = difference.isNegative
        ? 'Испитот е поминат'
        : '${difference.inDays} дена, ${difference.inHours % 24} часа';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Детали за испитот'),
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
            const SizedBox(height: 25),
            ListTile(
              leading: const Icon(Icons.calendar_today),
              title: const Text('Датум'),
              subtitle: Text(
                '${exam.dateTime.day}.${exam.dateTime.month}.${exam.dateTime.year}',
              ),
            ),
            ListTile(
              leading: const Icon(Icons.access_time),
              title: const Text('Време'),
              subtitle: Text(
                '${exam.dateTime.hour.toString().padLeft(2, '0')}:${exam.dateTime.minute.toString().padLeft(2, '0')}',
              ),
            ),
            ListTile(
              leading: const Icon(Icons.location_on),
              title: const Text('Простории'),
              subtitle: Text(exam.rooms.join(', ')),
            ),
            const Divider(height: 30),
            const Text(
              'Преостанато време до испитот:',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              countdown,
              style: const TextStyle(
                fontSize: 22,
                color: Colors.blue,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
