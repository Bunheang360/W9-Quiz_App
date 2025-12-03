import 'package:flutter/material.dart';
import '../ui/screens/welcome_screen.dart';
import '../ui/screens/question_screen.dart';
import '../data/question.dart';
import '../ui/screens/result_screen.dart';

class QuizApp extends StatefulWidget {
  const QuizApp({super.key});

  @override
  State<QuizApp> createState() => _QuizAppState();
}

class _QuizAppState extends State<QuizApp> {
  List<String> selectedAnswer = [];
  Widget? currentScreen;

  @override
  void initState() {
    super.initState();
    currentScreen = WelcomeScreen(startQuiz: switchScreen);
  }

  void switchScreen() {
    setState(() {
      currentScreen = QuestionScreen(onSelectAnswer: chooseAnswer);

      if (currentScreen == ResultScreen) {
        currentScreen = ResultScreen(
          chosenAnswer: selectedAnswer,
          onRestart: restartQuiz,
        );
      }
    });
  }

  void chooseAnswer(String answer) {
    selectedAnswer.add(answer);

    if (selectedAnswer.length == questions.length) {
      setState(() {
        currentScreen = ResultScreen(
          chosenAnswer: selectedAnswer,
          onRestart: restartQuiz,
        );
      });
    }
  }

  void restartQuiz() {
    setState(() {
      selectedAnswer = [];
      currentScreen = QuestionScreen(onSelectAnswer: chooseAnswer);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(255, 24, 146, 255),
                Color.fromARGB(255, 131, 196, 255),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: currentScreen,
        ),
      ),
    );
  }
}
