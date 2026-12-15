import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:mis_lab1/data/exams_data.dart';
import 'package:mis_lab1/main.dart';
import 'package:mis_lab1/screens/exam_detail_screen.dart';
import 'package:mis_lab1/utils/date_formatter.dart';

void main() {
  test('exams are 12 and sorted ascending by date', () {
    expect(examsData.length, 12);
    for (var i = 1; i < examsData.length; i++) {
      expect(examsData[i - 1].dateTime.isAfter(examsData[i].dateTime), isFalse);
    }
  });

  test('date formatter', () {
    final d = DateTime(2027, 1, 5, 9, 5);
    expect(DateFormatter.date(d), '05.01.2027');
    expect(DateFormatter.time(d), '09:05');
    expect(DateFormatter.monthShort(d), 'ЈАН');
  });

  test('remaining time never negative', () {
    final now = DateTime(2026, 12, 15, 10, 0);
    expect(
      DateFormatter.remaining(DateTime(2026, 12, 18, 13, 0), now),
      '3 дена, 3 часа',
    );
    expect(
      DateFormatter.remaining(DateTime(2026, 12, 1, 9, 0), now),
      '0 дена, 0 часа (Поминат)',
    );
  });

  testWidgets('list shows title, badge and opens detail', (tester) async {
    tester.view.physicalSize = const Size(1170, 2532);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const ExamScheduleApp());

    expect(find.text('Распоред за испити - $studentIndex'), findsOneWidget);
    expect(find.text('Вкупно испити: 12'), findsOneWidget);

    await tester.tap(find.text(examsData.first.subjectName));
    await tester.pumpAndSettle();

    expect(find.byType(ExamDetailScreen), findsOneWidget);
    expect(find.text('Детали за испит'), findsOneWidget);
    expect(find.text('ПРОСТОРИИ'), findsOneWidget);
  });
}
