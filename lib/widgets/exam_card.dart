import 'package:material_ui/material_ui.dart';

import '../models/exam.dart';
import '../theme/app_theme.dart';
import '../utils/date_formatter.dart';

class ExamCard extends StatelessWidget {
  const ExamCard({
    super.key,
    required this.exam,
    required this.isPast,
    required this.onTap,
  });

  final Exam exam;
  final bool isPast;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final iconColor = isPast ? AppColors.pastMuted : AppColors.accent;

    return Card(
      clipBehavior: Clip.antiAlias,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      color: isPast ? AppColors.pastSurface : AppColors.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(
          color: isPast ? AppColors.pastBorder : AppColors.border,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 14, 8, 14),
          child: Row(
            children: [
              _DateBlock(dateTime: exam.dateTime, isPast: isPast),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            exam.subjectName,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: AppText.cardTitle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        ExamStatusPill(isPast: isPast),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      crossAxisAlignment: WrapCrossAlignment.center,
                      runSpacing: 4,
                      children: [
                        _Meta(
                          icon: Icons.calendar_today_outlined,
                          color: iconColor,
                          text: DateFormatter.date(exam.dateTime),
                        ),
                        const Padding(
                          padding: EdgeInsets.symmetric(horizontal: 6),
                          child: Text('·', style: AppText.meta),
                        ),
                        _Meta(
                          icon: Icons.access_time_rounded,
                          color: iconColor,
                          text: DateFormatter.time(exam.dateTime),
                        ),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        Icon(
                          Icons.meeting_room_outlined,
                          size: 14,
                          color: iconColor,
                        ),
                        const SizedBox(width: 5),
                        Expanded(
                          child: Text(
                            exam.rooms.join(', '),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppText.meta,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 4),
              const Icon(
                Icons.chevron_right_rounded,
                size: 20,
                color: AppColors.chevron,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Meta extends StatelessWidget {
  const _Meta({required this.icon, required this.color, required this.text});

  final IconData icon;
  final Color color;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: color),
        const SizedBox(width: 5),
        Text(text, style: AppText.meta),
      ],
    );
  }
}

class _DateBlock extends StatelessWidget {
  const _DateBlock({required this.dateTime, required this.isPast});

  final DateTime dateTime;
  final bool isPast;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 54,
      height: 60,
      decoration: BoxDecoration(
        color: isPast ? AppColors.pastBadgeBg : AppColors.accentSoft,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            DateFormatter.monthShort(dateTime),
            style: TextStyle(
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.6,
              color: isPast ? AppColors.pastMuted : AppColors.accent,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            DateFormatter.day(dateTime),
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              height: 1.1,
              color: isPast ? AppColors.pastInk : AppColors.accentStrong,
              fontFeatures: AppText.tabular,
            ),
          ),
        ],
      ),
    );
  }
}

class ExamStatusPill extends StatelessWidget {
  const ExamStatusPill({super.key, required this.isPast});

  final bool isPast;

  @override
  Widget build(BuildContext context) {
    final fg = isPast ? AppColors.pastInk : AppColors.accentStrong;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: isPast ? AppColors.pastBadgeBg : AppColors.accentSoft,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (isPast)
            Icon(Icons.check_rounded, size: 12, color: fg)
          else
            Container(
              width: 6,
              height: 6,
              decoration: const BoxDecoration(
                color: AppColors.accent,
                shape: BoxShape.circle,
              ),
            ),
          const SizedBox(width: 5),
          Text(
            isPast ? 'Поминат' : 'Иден',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w700,
              color: fg,
            ),
          ),
        ],
      ),
    );
  }
}
