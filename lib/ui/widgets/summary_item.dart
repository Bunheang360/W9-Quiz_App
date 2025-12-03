import 'package:flutter/material.dart';
import './question_identifier.dart';

class SummaryItem extends StatelessWidget {
  final Map<String, Object> itemResult;

  const SummaryItem(this.itemResult, {super.key});

  @override
  Widget build(BuildContext context) {
    final isCorrectAnswer =
        itemResult['player_answer'] == itemResult['correct_answer'];

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        QuestionIdentifier(
          isCorrectAnswer: isCorrectAnswer,
          questionIndex: itemResult['question_index'] as int,
        ),
        SizedBox(width: 20),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                itemResult['question'] as String,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 5),
              Text(
                itemResult['player_answer'] as String,
                style: TextStyle(color: Color.fromARGB(255, 202, 171, 252)),
              ),
              Text(
                itemResult['correct_answer'] as String,
                style: TextStyle(color: Color.fromARGB(255, 281, 254, 245)),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
