import 'package:material_ui/material_ui.dart';

import 'screens/exam_list_screen.dart';
import 'theme/app_theme.dart';

const String studentIndex = '231239';

void main() {
  runApp(const ExamScheduleApp());
}

class ExamScheduleApp extends StatelessWidget {
  const ExamScheduleApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Распоред за испити',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      home: const ExamListScreen(studentIndex: studentIndex),
    );
  }
}
