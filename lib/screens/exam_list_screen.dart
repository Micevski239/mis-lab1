import 'package:material_ui/material_ui.dart';

import '../data/exams_data.dart';
import '../theme/app_theme.dart';
import '../widgets/exam_card.dart';
import '../widgets/exam_count_badge.dart';
import 'exam_detail_screen.dart';

class ExamListScreen extends StatelessWidget {
  const ExamListScreen({super.key, required this.studentIndex});

  final String studentIndex;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final pastCount = examsData.where((e) => e.isPastAt(now)).length;

    return Scaffold(
      appBar: AppBar(
        title: Text('Распоред за испити - $studentIndex'),
        bottom: AppTheme.appBarHairline,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
        itemCount: examsData.length,
        itemBuilder: (context, index) {
          final exam = examsData[index];
          return ExamCard(
            exam: exam,
            isPast: exam.isPastAt(now),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (_) => ExamDetailScreen(exam: exam),
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: ExamCountBadge(
        total: examsData.length,
        upcoming: examsData.length - pastCount,
        past: pastCount,
      ),
    );
  }
}
