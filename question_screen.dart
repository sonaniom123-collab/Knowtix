import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'result_screen.dart';
import 'dart:async';
class QuestionScreen extends StatefulWidget {
  final String topic;
  final int categoryIndex;
  final int topicIndex;
  const QuestionScreen({
    super.key,
    required this.topic,
    required this.categoryIndex,
    required this.topicIndex,
  });
  @override
  State<QuestionScreen> createState() => _QuestionScreenState();
}
class _QuestionScreenState extends State<QuestionScreen> {
  int currentIndex = 0;
  int score = 0;
  List<Map<String, dynamic>> userAnswers = [];
  Set<int> favoriteQuestions = {};
  List questions = [];
  String? selectedOption;
  Timer? _timer;
  int remainingTime = 120;
  String formatTime(int seconds) {
    int minutes = seconds ~/ 60;
    int secs = seconds % 60;
    return '${minutes.toString().padLeft(2,'0')}:${secs.toString().padLeft(2,'0')}';
  }
  @override
  void initState() {
    super.initState();
    loadJson();
    startTimer();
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
  void startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (remainingTime > 0) {
          remainingTime--;
        } else {
          // Time is up → automatically show result
          _timer?.cancel();
          showResult();
        }
      });
    });
  }
  void showResult() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        backgroundColor: Colors.black,
        title: const Text("Quiz Completed 🎉",
            style: TextStyle(color: Colors.white)),
        content: Text(
          "Score: $score / ${questions.length}",
          style: const TextStyle(color: Colors.white),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              Navigator.pop(context);
            },
            child: const Text("Back"),
          )
        ],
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
      backgroundColor: const Color(0xFF020408),
      appBar: AppBar(
        backgroundColor: Colors.black,
        iconTheme: const IconThemeData(color: Colors.cyan),
        title: Text(
          widget.topic,
          style: const TextStyle(
            color: Colors.cyan,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(
                  "Time Left: ${formatTime(remainingTime)}",
                  style: const TextStyle(
                    color: Colors.cyanAccent,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      q['q'],
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      favoriteQuestions.contains(currentIndex)
                          ? Icons.star
                          : Icons.star_border,
                      color: Colors.yellowAccent,
                    ),
                    onPressed: () {
                      setState(() {
                        if (favoriteQuestions.contains(currentIndex)) {
                          favoriteQuestions.remove(currentIndex);
                        } else {
                          favoriteQuestions.add(currentIndex);
                        }
                      });
                    },
                  ),
                  const SizedBox(height: 20),
                ],
              ),
              const SizedBox(height: 20),
              Column(
                children: (q['options'] as List).map<Widget>((option) {
                  bool isSelected = selectedOption == option;
                  return Container(
                    width: double.infinity,
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                        isSelected ? Colors.cyan : Colors.black,
                        side: const BorderSide(color: Colors.cyan),
                      ),
                      onPressed: () {
                        setState(() {
                          selectedOption = option;
                        });
                      },
                      child: Text(
                        option,
                        style: TextStyle(
                          color: isSelected ? Colors.black : Colors.white,
                        ),
                      ),
                    ),
                  );
                }).toList(),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.cyan,
                ),
                onPressed: () {
                  if (selectedOption == null) return;
                  final correctAnswer = questions[currentIndex]['answer'];
                  // store answer
                  userAnswers.add({
                    "question": questions[currentIndex]['q'],
                    "selected": selectedOption,
                    "correct": correctAnswer,
                  });
                  // update score
                  if (selectedOption == correctAnswer) {
                    score++;
                  }
                  if (currentIndex < questions.length - 1) {
                    setState(() {
                      currentIndex++;
                      selectedOption = null;
                    });
                  } else {
                    _timer?.cancel();
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ResultScreen(
                          score: score,
                          total: questions.length,
                          answers: userAnswers,
                          favorites: favoriteQuestions,
                        ),
                      ),
                    );
                  }
                },
                child: const Text(
                  "NEXT",
                  style: TextStyle(color: Colors.black),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}