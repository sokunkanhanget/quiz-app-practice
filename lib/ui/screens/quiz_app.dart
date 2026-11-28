
import 'package:flutter/material.dart';

import '../../service/quiz_service.dart';
import '../theme/theme.dart';
import 'welcome/welcome_screen.dart';
import 'questions/question_screen.dart';
import 'result/result_screen.dart';

enum QuizState { welcome, question, result }

class QuizApp extends StatefulWidget {
  final QuizService quizService;

  const QuizApp({
    super.key,
    required this.quizService,
  });

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  QuizState quizState = QuizState.welcome;
  int currentQuestion = 0;

  void onStartPressed() {
    setState(() {
      quizState = QuizState.question;
    });
  }

  void onAnswerSelected(String answer) {
    int totalQuestion =
        widget.quizService.quiz.questions.length;

    setState(() {
      if (currentQuestion < totalQuestion - 1) {
        currentQuestion++;
      } else {
        quizState = QuizState.result;
      }
    });
  }

  void onReStartPressed() {
    setState(() {
      quizState = QuizState.welcome;
      currentQuestion = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget screen;

    switch (quizState) {
      case QuizState.welcome:
        screen = WelcomeScreen(
          title: widget.quizService.quiz.title,
          onStartPresssed: onStartPressed,
        );
        break;

      case QuizState.question:
        screen = QuestionScreen(
          // questions: widget.quizService.quiz.questions[currentQuestion],
          onAnswerSelected: onAnswerSelected,
        );
        break;

      case QuizState.result:
        screen = ResultScreen(
          onReStartPressed: onReStartPressed,
        );
        break;
    }

    return MaterialApp(
      home: Scaffold(
        backgroundColor: AppTheme.primaryColor,
        body: Center(
          child: screen,
        ),
      ),
    );
  }
}
