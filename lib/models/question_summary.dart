import 'package:flutter/material.dart';

class QuestionSummary extends StatelessWidget {
  const QuestionSummary({super.key, required this.getSummaryData});
  final List<Map<String, Object>> getSummaryData;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 300,
      child: SingleChildScrollView(
        child: Column(
          children: getSummaryData.map((data) {
            return Row(
              children: [
                Text(((data['id'] as int) + 1,).toString()),
                Expanded(
                  child: Column(
                    children: [
                      Text(data['question'] as String),
                      SizedBox(height: 5),
                      Text(data['user_answer'] as String),
                      SizedBox(height: 5),
                      Text(data['correct_answer'] as String),
                    ],
                  ),
                ),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
}
