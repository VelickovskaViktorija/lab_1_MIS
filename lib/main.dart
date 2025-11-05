import 'package:flutter/material.dart';
import 'models/exam.dart';
import 'screens/home_screen.dart';
import 'screens/exam_detail_screen.dart';

void main() {
  runApp(ExamScheduleApp());
}

class ExamScheduleApp extends StatelessWidget 
{
  const ExamScheduleApp({super.key});

  @override
  Widget build(BuildContext context)
   {
    return MaterialApp(
      title: 'Распоред за испити',
      theme: ThemeData(primarySwatch: Colors.indigo),
      initialRoute: '/',
      routes: 
      {
        '/': (context) => HomeScreen(),
        ExamDetailScreen.routeName: (context) => ExamDetailScreen(),
      },
    );
  }
}

// Hardcoded lista na exams
List<Exam> hardcodedExams = [
  Exam(name: 'Структурно програмирање', dateTime: DateTime(2025, 12, 11, 9, 0), rooms: ['215', '200AB', '138', '13', '117']),
  Exam(name: 'Калкулус', dateTime: DateTime(2025, 12, 12, 14, 0), rooms: ['223', '225']),
  Exam(name: 'Вовед во компјутерски науки', dateTime: DateTime(2025, 12, 13, 10, 0), rooms: ['200A', '200B', '215','138']),
  Exam(name: 'Алгоритми и податочни структури', dateTime: DateTime(2025, 12, 14, 13, 0), rooms: ['215', '200AB', '138', '13', '117']),
  Exam(name: 'Компјутерски мрежи и безбедност', dateTime: DateTime(2026, 1, 15, 11, 0), rooms: ['215', '200AB', '138', '13', '117']),
  Exam(name: 'Веројатност и статистика', dateTime: DateTime(2025, 11, 20, 9, 30), rooms: ['223', '225']),
  Exam(name: 'Вовед во науката за податоци', dateTime: DateTime(2025, 12, 10, 15, 0), rooms: ['200A', '200B', '215','138']),
  Exam(name: 'Бизнис и менаџмент', dateTime: DateTime(2025, 9, 30, 10, 0), rooms: ['13', '138']),
  Exam(name: 'Оперативни системи', dateTime: DateTime(2026, 2, 5, 8, 30), rooms: ['215', '200AB', '138', '13', '117']),
  Exam(name: 'Бази на податоци', dateTime: DateTime(2025, 11, 25, 12, 0), rooms: ['215', '200AB', '138', '13', '117', '200V']),
  Exam(name: 'Мобилни информациски системи', dateTime: DateTime(2025, 12, 20, 9, 0), rooms: ['215', '200AB']),
  Exam(name: 'Архитектура и организација на компјутери', dateTime: DateTime(2026, 3, 2, 10, 0), rooms: ['215', '200AB', '138', '13', '117']),
  Exam(name: 'Дизајн и архитектура на софтвер', dateTime: DateTime(2025, 10, 28, 17, 0), rooms: ['215', '200AB', '138']),
  Exam(name: 'Програмирање на видео игри', dateTime: DateTime(2025, 11, 28, 16, 0), rooms: ['12', '13']),
  Exam(name: 'Анализа на софтверските барања', dateTime: DateTime(2025, 11, 29, 16, 0), rooms: ['12', '13', '200AB', '215']),
  Exam(name: 'Објектно-ориентирано програмирање', dateTime: DateTime(2026, 1, 29, 8, 0), rooms: ['215', '200AB', '138', '13', '117']),
  Exam(name: 'Основи на Веб дизајн', dateTime: DateTime(2026, 3, 29, 11, 0), rooms: ['215', '200AB', '138', '13', '117']),
  Exam(name: 'Менаџмент информациски системи', dateTime: DateTime(2025, 11, 25, 13, 0), rooms: ['215', '200AB', '138', '13', '117']),
  Exam(name: 'Дискретна математика', dateTime: DateTime(2026, 1, 11, 12, 0), rooms: ['215', '117']),
  Exam(name: 'Дизајн на интеракцијата човек-компјутер', dateTime: DateTime(2026, 1, 27, 14, 0), rooms: ['215', '200AB', '138', '13', '117']),


];
