import 'package:flutter/material.dart';
import 'package:personality_test1/models/personality.dart';
import 'package:personality_test1/models/question.dart';

class QuestionScreen extends StatelessWidget {
  final Question question;
  final void Function(Personality) onAnswer;
  final int questionNumber;
  final int totalQuestions;
  const QuestionScreen({
    required this.question,
    required this.onAnswer,
    required this.questionNumber,
    required this.totalQuestions,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 138, 10, 189),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "How Do You Approach A Difficult Decision",
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.w200,
                color: Colors.white,
              ),
            ),
            SizedBox(height: 12),
            Text(
              question.text,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.w400,
              ),
            ),
            SizedBox(height: 24),
            ...question.answers
                .map(
                  (a) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () => onAnswer(a.personality),
                        style: ElevatedButton.styleFrom(
                          shape: StadiumBorder(),
                          padding: EdgeInsets.symmetric(vertical: 14),
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.blueGrey,
                          elevation: 2,
                        ),
                        child: Text(a.text, textAlign: TextAlign.center),
                      ),
                    ),
                  ),
                )
                .toList(),
          ],
        ),
      ),
    );
  }
}
