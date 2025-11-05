import 'package:flutter/material.dart';
import '../models/exam.dart';
import 'package:intl/intl.dart';

class ExamCard extends StatelessWidget
 {
  final Exam exam;

  const ExamCard({super.key, required this.exam});

  @override
  Widget build(BuildContext context)
   {
    final now = DateTime.now();
    final examDate = exam.dateTime;
    final difference = examDate.difference(now);
    final days = difference.inDays;
    final isToday = examDate.year == now.year &&
        examDate.month == now.month &&
        examDate.day == now.day;
    final isPast = examDate.isBefore(now) && !isToday;
    final isFuture = examDate.isAfter(now) && !isToday;

    
    Color cardColor;
    if (isToday) {
      cardColor = Colors.blue[100]!;
    } else if (isPast) {
      cardColor = Colors.yellow[200]!;
    } else {
      cardColor = Colors.green[100]!;
    }


    String statusText;
    if (isToday) 
    {
      statusText = 'Испитот е денес во ${DateFormat('HH:mm').format(examDate)}';
    } else if (isPast) 
    {
      statusText = 'Испитот се полагаше пред ${days.abs()} дена';
    } else
     {
      statusText = 'Преостанува време: $days дена';
    }

    return Card(
      color: cardColor,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      elevation: 4,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(exam.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.calendar_today, size: 16),
                const SizedBox(width: 4),
                Text(DateFormat('dd.MM.yyyy').format(examDate)),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.access_time, size: 16),
                const SizedBox(width: 4),
                Text(DateFormat('HH:mm').format(examDate)),
              ],
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                const Icon(Icons.room, size: 16),
                const SizedBox(width: 4),
                Text(exam.rooms.join(', ')),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              statusText,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
          ],
        ),
      ),
    );
  }
}
