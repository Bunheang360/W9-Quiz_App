import 'package:flutter/material.dart';
import '../../data/question.dart';
import '../screens/question_summary.dart';

class ResultScreen extends StatelessWidget {
  final List<String> chosenAnswer;
  final void Function() onRestart;

  const ResultScreen({
    super.key,
    required this.chosenAnswer,
    required this.onRestart,
  });

  List<Map<String, Object>> getSummaryResult() {
    final List<Map<String, Object>> summary = [];

    for (int i = 0; i < chosenAnswer.length; i++) {
      summary.add({
        'question_index': i,
        'question': questions[i].question,
        'correct_answer': questions[i].answers[0],
        'player_answer': chosenAnswer[i],
      });
    }
    return summary;
  }

  @override
  Widget build(BuildContext context) {
    final summaryResult = getSummaryResult();
    final numOfQuestion = questions.length;
    final numOfCorrectAnswer = summaryResult.where((result) {
      return result['player_answer'] == result['correct_answer'];
    }).length;

    return SizedBox(
      width: double.infinity,
      child: Container(
        margin: const EdgeInsets.all(40),
        alignment: Alignment.center,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'You\'ve answered $numOfCorrectAnswer out of $numOfQuestion questions correctly!',
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 30),
            QuestionSummary(summaryResult),
            SizedBox(height: 30),
            TextButton.icon(
              onPressed: onRestart,
              style: TextButton.styleFrom(foregroundColor: Colors.white),
              icon: Icon(Icons.refresh),
              label: Text('Restart Quiz'),
            ),
          ],
        ),
      ),
    );
  }
}
