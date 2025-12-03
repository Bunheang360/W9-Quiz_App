import 'package:flutter/material.dart';
import '../widgets/summary_item.dart';

class QuestionSummary extends StatelessWidget {
  final List<Map<String, Object>> summaryResult;

  QuestionSummary(this.summaryResult, {super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 400,
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: summaryResult.map((result) {
            return SummaryItem(result);
          }).toList(),
        ),
      ),
    );
  }
}
