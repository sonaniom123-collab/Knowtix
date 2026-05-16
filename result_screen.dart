import 'package:flutter/material.dart';
class ResultScreen extends StatelessWidget {
  final int score;
  final int total;
  final List answers;
  final Set favorites;
  const ResultScreen({
    super.key,
    required this.score,
    required this.total,
    required this.answers,
    required this.favorites,
  });
  String getGrade() {
    double percent = (score / total) * 100;
    if (percent >= 80) return "A";
    if (percent >= 60) return "B";
    if (percent >= 40) return "C";
    return "D";
  }
  @override
  Widget build(BuildContext context) {
    var sortedAnswers = [...answers];
    sortedAnswers.sort((a, b) {
      int aFav = favorites.contains(answers.indexOf(a)) ? 0 : 1;
      int bFav = favorites.contains(answers.indexOf(b)) ? 0 : 1;
      return aFav - bFav;
    });
    return Scaffold(
      backgroundColor: const Color(0xFF020408),
      appBar: AppBar(
        backgroundColor: Colors.black,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.cyan),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          "Result",
          style: TextStyle(color: Colors.cyan),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Text(
              "Score: $score / $total",
              style: const TextStyle(
                color: Colors.white,
                fontSize: 22,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              "Grade: ${getGrade()}",
              style: const TextStyle(
                color: Colors.cyan,
                fontSize: 20,
              ),
            ),
            const SizedBox(height: 20),
            // Review section
            const Text(
              "Review:",
              style: TextStyle(color: Colors.white, fontSize: 18),
            ),
            const SizedBox(height: 10),
            ...answers.asMap().entries.map((entry) {
              int index = entry.key;
              var ans = entry.value;
              bool isCorrect = ans['selected'] == ans['correct'];
              return Card(
                color: const Color(0xFF1B1D22),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                child: Padding(
                  padding: const EdgeInsets.all(10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(ans['question'], style: const TextStyle(color: Colors.white)),
                      Text("Your: ${ans['selected']}", style: TextStyle(color: isCorrect ? Colors.green : Colors.red)),
                      Text("Correct: ${ans['correct']}", style: const TextStyle(color: Colors.cyan)),
                      if (favorites.contains(index))
                        const Icon(Icons.star, color: Colors.yellow)
                    ],
                  ),
                ),
              );
            }),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.cyan),
              onPressed: () {
                Navigator.pop(context); // goes back to question screen to restart
              },
              child: const Text("Retake Quiz", style: TextStyle(color: Colors.black)),
            )
          ],
        ),
      ),
    );
  }
}