import 'package:flutter/material.dart';
import '../models/exam.dart';
import '../widgets/exam_card.dart';
import '../main.dart';
import 'exam_detail_screen.dart';

class HomeScreen extends StatelessWidget {
  final int indexNumber = 226036;

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    List<Exam> exams = List<Exam>.from(hardcodedExams);
    exams.sort((a, b) => a.dateTime.compareTo(b.dateTime));

    return Scaffold(
      appBar: AppBar(title: Text('Распоред за испити - $indexNumber')),
      body: Stack(
        children: [
          ListView.builder(
            padding: EdgeInsets.only(bottom: 80),
            itemCount: exams.length,
            itemBuilder: (context, index) {
              final exam = exams[index];
              return InkWell(
                onTap: () {
                  Navigator.pushNamed(
                    context,
                    ExamDetailScreen.routeName,
                    arguments: exam,
                  );
                },
                child: ExamCard(exam: exam),
              );
            },
          ),
          Positioned(
            left: 16,
            right: 16,
            bottom: 16,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Chip(
                  elevation: 4,
                  label: Text('Вкупно испити: ${exams.length}', style: TextStyle(fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
