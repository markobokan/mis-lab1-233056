import 'package:flutter_test/flutter_test.dart';
import 'package:exam_schedule/main.dart';

void main() {
  testWidgets('Exam schedule displays the exam list', (tester) async {
    await tester.pumpWidget(const ExamScheduleApp());

    expect(find.text('Распоред за испити - 233056'), findsOneWidget);
    expect(find.text('Напредно програмирање'), findsOneWidget);
    expect(find.text('Вкупно испити: 10'), findsOneWidget);
  });

  testWidgets('Tapping an exam opens its details', (tester) async {
    await tester.pumpWidget(const ExamScheduleApp());

    await tester.tap(find.text('Напредно програмирање'));
    await tester.pumpAndSettle();

    expect(find.text('Детали за испитот'), findsOneWidget);
    expect(find.text('Преостанато време до испитот:'), findsOneWidget);
    expect(find.text('Лабораторија 1, Лабораторија 2'), findsOneWidget);
  });
}
