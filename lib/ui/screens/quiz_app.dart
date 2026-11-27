import 'package:flutter/material.dart';
import 'package:w9_practice/model/question.dart';

import '../../service/quiz_service.dart';
import '../theme/theme.dart';
import 'welcome/welcome_screen.dart';
import 'questions/question_screen.dart';
import 'result/result_screen.dart';

enum QuizState { welcome, question, result} 

class QuizApp extends StatefulWidget {
  final QuizService quizService;

  const QuizApp({super.key, required this.quizService});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  QuizState quizState = QuizState.welcome;
  int currentQuestion = 0;

  void onStartPressed() {
    // todo: Navigate to the question screen
    setState(() {
      currentQuestion = 0;
      quizState = QuizState.question;

    });
  }

  void onAnswerSelected(String answer) {
    // todo: Navigate to the next question
    int totalQuestion = widget.quizService.quiz.questions.length;
    setState(() {
      if ( currentQuestion < totalQuestion - 2) {
        currentQuestion++;
      } else {
        quizState = QuizState.result;

      }
    });

  }

  void onReStartPressed() {
    // todo: Navigate to the welcome screen
    setState(() {
      quizState = QuizState.welcome;
    });

  }

  @override
  Widget build(BuildContext context) {
    Widget screen;

    switch (quizState) {
      case QuizState.welcome:
        screen = WelcomeScreen(
          title: widget.quizService.quiz.title, 
          onStartPresssed: onStartPressed
        );
      case QuizState.question:
        screen = QuestionScreen(
          onAnswerSelected: onAnswerSelected
        );
      
      case QuizState.result:
        screen = ResultScreen(
          onReStartPressed: onReStartPressed
        );
    }
    return MaterialApp(
      home: Scaffold(
        backgroundColor: AppTheme.primaryColor,
        body: Center(
          child: WelcomeScreen(title: widget.quizService.quiz.title, onStartPresssed: onStartPressed) ,
          // Temporary welcome screen !! To be updated
        ),
      ),
    );
  }
}
