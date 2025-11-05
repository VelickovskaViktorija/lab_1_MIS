import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/exam.dart';

class ExamDetailScreen extends StatelessWidget {
  static const routeName = '/exam-detail';

  const ExamDetailScreen({super.key});

  @override
  Widget build(BuildContext context) 
  {
    final Exam exam = ModalRoute.of(context)!.settings.arguments as Exam;
    final now = DateTime.now();
    final examDate = exam.dateTime;
    final difference = examDate.difference(now);
    final days = difference.inDays;
    final hours = difference.inHours % 24;

    
    final isToday = examDate.year == now.year &&
        examDate.month == now.month &&
        examDate.day == now.day;
    final isPast = examDate.isBefore(now) && !isToday;
    final isFuture = examDate.isAfter(now) && !isToday;

    String message;
    Color bgColor;

    if (isToday)
    {
      message = 'Испитот е денес во ${DateFormat('HH:mm').format(examDate)}.';
      bgColor = Colors.blue[100]!;
    } else if (isPast) {
      message = 'Испитот се полагаше пред ${days.abs()} дена.';
      bgColor = Colors.yellow[200]!;
    } else {
      message = 'Испитот ќе се одржи за: $days дена и $hours часа.';
      bgColor = Colors.green[100]!;
    }

    return Scaffold(
      appBar: AppBar(title: Text(exam.name)),
      body: Container(
        color: bgColor,
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Датум: ${DateFormat('dd.MM.yyyy').format(exam.dateTime)}', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 8),
            Text('Време: ${DateFormat('HH:mm').format(exam.dateTime)}', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 8),
            Text('Простории: ${exam.rooms.join(', ')}', style: const TextStyle(fontSize: 18)),
            const SizedBox(height: 20),
            Text(
              message,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }
}
