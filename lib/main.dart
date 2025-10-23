import 'dart:math';

import 'package:flutter/material.dart';
import 'package:quizzler/Question.dart';
import 'package:quizzler/quiz_brain.dart';
import 'package:quickalert/quickalert.dart';

QuizBrain quizBrain = QuizBrain();
void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(backgroundColor: Colors.black87, body: Quizzer()),
    );
  }
}

class Quizzer extends StatefulWidget {
  const Quizzer({super.key});

  @override
  State<Quizzer> createState() => _QuizzerState();
}

class _QuizzerState extends State<Quizzer> {
  int counter = 0;
  int score = 0;
  // int randomNumber = random.

  String answer = "";
  List<Icon> scoreKeeper = [];
  int random = Random().nextInt(99);

  Expanded button(String text, Color color) {
    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Container(
          color: color,
          child: TextButton(
            onPressed: () => {
              setState(() {
                if (text == "صح") {
                  answer = "true";
                } else {
                  answer = "false";
                }
                check();
              }),
            },
            child: Text(
              text,
              style: TextStyle(color: Colors.white, fontSize: 32),
            ),
          ),
        ),
      ),
    );
  }

  void check() {
    
    if (quizBrain.getAllQuitaions(random).answer == answer) {
      scoreKeeper.add(Icon(Icons.check, color: Colors.green));
      ++score;
    } else {
      scoreKeeper.add(Icon(Icons.close, color: Colors.red));
    }

    if (9 == counter) {
      QuickAlert.show(
        context: context,
        type: QuickAlertType.success,
        text: "خلصت الاسئلة جبت $score من 10",
      );
      startOver();
      return;
    }
    counter += 1;
    random = Random().nextInt(99);
  }

  void startOver() {
    counter = 0;
    score = 0;
    scoreKeeper = [];
    random = Random().nextInt(99);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          flex: 4,
          child: Center(
            child: Text(
              quizBrain.getAllQuitaions(random).question,
              style: TextStyle(color: Colors.white70, fontSize: 30),
            ),
          ),
        ),
        button("صح", Colors.green.shade700),
        button("غلط", Colors.red),
        Row(children: scoreKeeper),
      ],
    );
  }
}
