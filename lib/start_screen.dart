import 'package:flutter/material.dart';

class StartScreen extends StatelessWidget {
  const StartScreen(this.startQuiz, {super.key});

  final void Function() startQuiz;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          "assets/images/quiz-logo.png",
          width: 300,
          color: const Color.fromARGB(125, 255, 255, 255),
        ),
        SizedBox(height: 50),
        Text(
          "Learn Flutter the fun way!",
          style: TextStyle(
            color: Colors.white,
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 40),
        OutlinedButton.icon(
          onPressed: startQuiz,

          icon: Icon(Icons.arrow_right_alt, color: Colors.white),
          style: OutlinedButton.styleFrom(
            foregroundColor: Colors.white,
            side: BorderSide(color: Colors.white),
            padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          ),

          label: Text("Start Quiz"),
        ),
      ],
    );
  }
}
