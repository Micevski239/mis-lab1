abstract final class DateFormatter {
  static const _monthsShort = [
    'ЈАН',
    'ФЕВ',
    'МАР',
    'АПР',
    'МАЈ',
    'ЈУН',
    'ЈУЛ',
    'АВГ',
    'СЕП',
    'ОКТ',
    'НОЕ',
    'ДЕК',
  ];

  static const _monthsFull = [
    'јануари',
    'февруари',
    'март',
    'април',
    'мај',
    'јуни',
    'јули',
    'август',
    'септември',
    'октомври',
    'ноември',
    'декември',
  ];

  static const _weekdays = [
    'понеделник',
    'вторник',
    'среда',
    'четврток',
    'петок',
    'сабота',
    'недела',
  ];

  static String _two(int n) => n.toString().padLeft(2, '0');

  static String date(DateTime d) => '${_two(d.day)}.${_two(d.month)}.${d.year}';

  static String time(DateTime d) => '${_two(d.hour)}:${_two(d.minute)}';

  static String monthShort(DateTime d) => _monthsShort[d.month - 1];

  static String day(DateTime d) => d.day.toString();

  static String fullDate(DateTime d) =>
      '${_weekdays[d.weekday - 1]}, ${d.day} ${_monthsFull[d.month - 1]} ${d.year}';

  static String remaining(DateTime target, DateTime now) {
    if (!target.isAfter(now)) return '0 дена, 0 часа (Поминат)';
    final diff = target.difference(now);
    return '${diff.inDays} дена, ${diff.inHours % 24} часа';
  }

  static String elapsed(DateTime target, DateTime now) {
    final days = now.difference(target).inDays;
    if (days == 0) return 'Испитот е поминат денес';
    return 'Испитот е поминат пред $days ${_days(days)}';
  }

  static String _days(int n) => n == 1 ? 'ден' : 'дена';
}
