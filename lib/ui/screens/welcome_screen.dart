import 'package:flutter/material.dart';

class WelcomeScreen extends StatelessWidget {
  final VoidCallback startQuiz;

  const WelcomeScreen({required this.startQuiz, super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset('lib/Assets/Week-9/quiz-logo.png', width: 300),
          SizedBox(height: 40),
          Text(
            'Quiz App',
            style: TextStyle(
              color: Color.fromARGB(255, 255, 255, 255),
              fontSize: 24,
            ),
          ),
          SizedBox(height: 40),
          OutlinedButton.icon(
            onPressed: () {
              startQuiz();
            },
            style: OutlinedButton.styleFrom(foregroundColor: Colors.white),
            label: Text('Start'),
            icon: Icon(Icons.arrow_right_alt),
          ),
        ],
      ),
    );
  }
}
