import 'package:material_ui/material_ui.dart';

import '../models/exam.dart';
import '../theme/app_theme.dart';
import '../utils/date_formatter.dart';
import '../widgets/detail_info_row.dart';

class ExamDetailScreen extends StatelessWidget {
  const ExamDetailScreen({super.key, required this.exam});

  final Exam exam;

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final isPast = exam.isPastAt(now);
    final remaining = DateFormatter.remaining(exam.dateTime, now);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Детали за испит'),
        bottom: AppTheme.appBarHairline,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          isPast
              ? _PastHeader(
                  exam: exam,
                  note: DateFormatter.elapsed(exam.dateTime, now),
                )
              : _UpcomingHeader(exam: exam, remaining: remaining),
          const SizedBox(height: 16),
          _SectionCard(
            child: Column(
              children: [
                DetailInfoRow(
                  icon: Icons.calendar_today_outlined,
                  label: 'Датум',
                  value: DateFormatter.date(exam.dateTime),
                  caption: DateFormatter.fullDate(exam.dateTime),
                  isPast: isPast,
                ),
                const Divider(),
                DetailInfoRow(
                  icon: Icons.access_time_rounded,
                  label: 'Време',
                  value: DateFormatter.time(exam.dateTime),
                  isPast: isPast,
                ),
                const Divider(),
                DetailInfoRow(
                  icon: Icons.hourglass_bottom_rounded,
                  label: 'Преостанато време',
                  value: remaining,
                  isPast: isPast,
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          _SectionCard(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.meeting_room_outlined,
                        size: 16,
                        color: isPast ? AppColors.pastMuted : AppColors.accent,
                      ),
                      const SizedBox(width: 6),
                      const Text('ПРОСТОРИИ', style: AppText.sectionLabel),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (final room in exam.rooms) _RoomChip(room: room),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _UpcomingHeader extends StatelessWidget {
  const _UpcomingHeader({required this.exam, required this.remaining});

  final Exam exam;
  final String remaining;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.darkPanel,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(999),
            ),
            child: const Text(
              'Иден испит',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            exam.subjectName,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              height: 1.2,
              letterSpacing: -0.3,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 18),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: Colors.white.withValues(alpha: 0.12)),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.timer_outlined,
                  size: 22,
                  color: AppColors.countdownIcon,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Преостанато време',
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                          color: Colors.white.withValues(alpha: 0.7),
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        remaining,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          fontFeatures: AppText.tabular,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PastHeader extends StatelessWidget {
  const _PastHeader({required this.exam, required this.note});

  final Exam exam;
  final String note;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.pastSurface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.pastBorder),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: AppColors.pastBadgeBg,
              borderRadius: BorderRadius.circular(999),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.check_rounded, size: 14, color: AppColors.pastInk),
                SizedBox(width: 5),
                Text(
                  'Поминат испит',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.pastInk,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Text(
            exam.subjectName,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              height: 1.2,
              letterSpacing: -0.3,
              color: AppColors.ink,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            note,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: AppColors.pastMuted,
              fontFeatures: AppText.tabular,
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      margin: EdgeInsets.zero,
      color: AppColors.surface,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: const BorderSide(color: AppColors.border),
      ),
      child: child,
    );
  }
}

class _RoomChip extends StatelessWidget {
  const _RoomChip({required this.room});

  final String room;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.chipFill,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.border),
      ),
      child: Text(
        room,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: AppColors.ink,
        ),
      ),
    );
  }
}
