import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:flutter/services.dart';
class QuizScreen extends StatefulWidget {
  final int categoryIndex;
  final int topicIndex;
  const QuizScreen({
    super.key,
    required this.categoryIndex,
    required this.topicIndex,
  });
  @override
  State<QuizScreen> createState() => _QuizScreenState();
}
class _QuizScreenState extends State<QuizScreen> {
  List questions = [];
  int currentIndex = 0;
  int score = 0;
  @override
  void initState() {
    super.initState();
    loadJson();
  }
  Future<void> loadJson() async {
    String data =
    await rootBundle.loadString('assets/data/quiz_data.json');
    var decoded = json.decode(data);
    setState(() {
      questions = decoded['quiz_data'][widget.categoryIndex]
      ['topics'][widget.topicIndex]['mcqs'];
    });
  }
  void checkAnswer(String selected) {
    if (selected == questions[currentIndex]['answer']) {
      score++;
    }
    if (currentIndex < questions.length - 1) {
      setState(() {
        currentIndex++;
      });
    } else {
      showResult();
    }
  }
  void showResult() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.black,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        contentPadding: const EdgeInsets.all(0),
        content: Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min, // fits content
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Back button+title
              Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    "Result",
                    style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 20),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Text(
                "Score: $score / ${questions.length}",
                style: const TextStyle(color: Colors.white, fontSize: 18),
              ),
              const SizedBox(height: 24),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    Navigator.pop(context);
                    Navigator.pop(context);
                  },
                  child: const Text("OK",
                    style: TextStyle(color: Colors.cyan),
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    if (questions.isEmpty) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }
     var q = questions[currentIndex];
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        title: const Text("Quiz"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              q['q'],
              style: const TextStyle(color:Colors.white,fontSize: 22),
            ),
            const SizedBox(height: 20),
            ...q['options'].map<Widget>((opt) {
              return  Container(
                margin: const EdgeInsets.symmetric(vertical: 8),
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[900],
                    padding: const EdgeInsets.all(15),
                  ),
                  onPressed: () => checkAnswer(opt),
                  child: Text(opt),
                ),
              );
            }).toList()
          ],
        ),
      ),
    );
  }
}