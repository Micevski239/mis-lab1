# Распоред за испити — Лабораториска вежба 1

Мобилни информациски системи, ФИНКИ 2026/2027. Индекс: 231239.

Flutter апликација која прикажува распоред на 12 испити, подредени хронолошки, со детален преглед и преостанато време до секој испит.

## Screenshots

| Листа на испити | Иден испит | Поминат испит |
|---|---|---|
| ![Листа](screenshots/1_lista.png) | ![Иден испит](screenshots/2_ispit_iden.png) | ![Поминат испит](screenshots/3_ispit_pominat.png) |

## Функционалности

- AppBar со наслов „Распоред за испити - 231239“
- Листа од 12 испити во `Card` виџети, подредени по датум
- За секој испит: име на предмет, датум, време и простории, со икони
- Различни бои за поминати (сиви) и идни (бели со зелен акцент) испити
- Беџ најдолу со вкупниот број на испити
- Детален екран при клик на картичка, со преостанато време во формат „X дена, Y часа“

## Структура

```
lib/
  main.dart
  models/exam.dart              класа Exam (subjectName, dateTime, rooms)
  data/exams_data.dart          статички (hardcoded) испити
  screens/exam_list_screen.dart
  screens/exam_detail_screen.dart
  widgets/exam_card.dart
  widgets/exam_count_badge.dart
  widgets/detail_info_row.dart
  theme/app_theme.dart
  utils/date_formatter.dart
```

## Стартување

```
flutter pub get
flutter run
```
