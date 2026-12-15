import '../models/exam.dart';

final List<Exam> _exams = [
  Exam(
    subjectName: 'Мобилни информациски системи',
    dateTime: DateTime(2026, 12, 18, 9, 0),
    rooms: const ['Лаб 215', 'Лаб 200АБ'],
  ),
  Exam(
    subjectName: 'Дискретна математика',
    dateTime: DateTime(2026, 12, 2, 10, 0),
    rooms: const ['Амфитеатар ФИНКИ'],
  ),
  Exam(
    subjectName: 'Веб програмирање',
    dateTime: DateTime(2026, 12, 22, 12, 30),
    rooms: const ['Лаб 138', 'Лаб 13'],
  ),
  Exam(
    subjectName: 'Алгоритми и податочни структури',
    dateTime: DateTime(2026, 12, 4, 8, 0),
    rooms: const ['Барака 2.2', 'Барака 3.1'],
  ),
  Exam(
    subjectName: 'Бази на податоци',
    dateTime: DateTime(2026, 12, 26, 10, 0),
    rooms: const ['Лаб 200АБ'],
  ),
  Exam(
    subjectName: 'Интеракција човек-компјутер',
    dateTime: DateTime(2026, 12, 8, 14, 0),
    rooms: const ['Лаб 215'],
  ),
  Exam(
    subjectName: 'Оперативни системи',
    dateTime: DateTime(2027, 1, 12, 9, 0),
    rooms: const ['Лаб 138', 'Лаб 215'],
  ),
  Exam(
    subjectName: 'Менаџмент на информациски системи',
    dateTime: DateTime(2026, 12, 10, 11, 0),
    rooms: const ['Барака 3.1'],
  ),
  Exam(
    subjectName: 'Компјутерски мрежи',
    dateTime: DateTime(2027, 1, 15, 13, 0),
    rooms: const ['Лаб 13', 'Барака 2.2'],
  ),
  Exam(
    subjectName: 'Софтверско инженерство',
    dateTime: DateTime(2027, 1, 19, 10, 30),
    rooms: const ['Амфитеатар ФИНКИ'],
  ),
  Exam(
    subjectName: 'Вештачка интелигенција',
    dateTime: DateTime(2027, 1, 22, 9, 0),
    rooms: const ['Лаб 200АБ', 'Лаб 138'],
  ),
  Exam(
    subjectName: 'Компјутерска безбедност',
    dateTime: DateTime(2027, 1, 27, 12, 0),
    rooms: const ['Барака 3.1', 'Лаб 13'],
  ),
];

final List<Exam> examsData = List.unmodifiable(
  [..._exams]..sort((a, b) => a.dateTime.compareTo(b.dateTime)),
);
