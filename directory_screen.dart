import 'package:flutter/material.dart';
import 'question_screen.dart';
class DirectoryScreen extends StatefulWidget {
  final String userName;
  const DirectoryScreen({super.key, required this.userName});
  @override
  State<DirectoryScreen> createState() => _DirectoryScreenState();
}
class _DirectoryScreenState extends State<DirectoryScreen> {
  int? expandedIndex;
  final List<Map<String, dynamic>> data = [
    {
      "title": "MATHS",
      "node": "SYSTEM_NODE: MATHS_CORE",
      "topics": [
        "ALGEBRA",
        "GEOMETRY",
        "TRIGONOMETRY",
        "CALCULUS",
        "STATISTICS",
        "NUMBER THEORY"
      ]
    },
    {
      "title": "SCIENCE",
      "node": "SYSTEM_NODE: SCIENCE_CORE",
      "topics": [
        "PHYSICS",
        "CHEMISTRY",
        "BIOLOGY",
        "ASTRONOMY",
        "ENVIRONMENT",
        "NANOTECH"
      ]
    },
    {
      "title": "COMPUTER",
      "node": "SYSTEM_NODE: COMPUTE_GRID",
      "topics": [
        "PROGRAMMING",
        "DATA STRUCTURES",
        "OPERATING SYSTEM",
        "DATABASE",
        "NETWORKING",
        "CYBER SECURITY"
      ]
    },
    {
      "title": "AI",
      "node": "SYSTEM_NODE: AI ENGINE",
      "topics": [
        "MACHINE LEARNING",
        "DEEP LEARNING",
        "NLP",
        "COMPUTER VISION",
        "ROBOTICS",
        "GENERATIVE AI"
      ]
    },
    {
      "title": "APTITUDE",
      "node": "SYSTEM_NODE: LOGIC_MATRIX",
      "topics": [
        "LOGICAL REASONING",
        "PUZZLES",
        "ANALYTICAL SKILLS",
        "QUANT APTITUDE",
        "DATA INTERPRETATION"
      ]
    },
    {
      "title": "GENERAL KNOWLEDGE",
      "node": "SYSTEM_NODE: GLOBAL_DATA",
      "topics": [
        "CURRENT AFFAIRS",
        "HISTORY",
        "GEOGRAPHY",
        "POLITICS",
        "ECONOMY",
        "CULTURE"
      ]
    }
  ];
  @override
  Widget build(BuildContext context) {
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
        title: Text(
            "Welcome, ${widget.userName}",
            style: TextStyle(color: Colors.white),
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: data.length,
        itemBuilder: (context, index) {
          final item = data[index];
          bool isExpanded = expandedIndex == index;
          return Container(
            margin: const EdgeInsets.only(bottom: 14),
            decoration: BoxDecoration(
              color: const Color(0xFF1B1D22).withOpacity(0.6),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.cyan.withOpacity(0.3)),
            ),
            child: Column(
              children: [
                ListTile(
                  title: Text(
                    item["title"],
                    style: const TextStyle(
                      color: Colors.cyan,
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),
                  subtitle: Text(
                    item["node"],
                    style: const TextStyle(color: Colors.grey, fontSize: 11),
                  ),
                  trailing: Icon(
                    isExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color: Colors.cyan,
                  ),
                  onTap: () {
                    setState(() {
                      expandedIndex = isExpanded ? null : index;
                    });
                  },
                ),
                if (isExpanded)
                  Column(
                    children: item["topics"].map<Widget>((topic) {
                      return ListTile(
                        leading: const Icon(Icons.arrow_right,
                            color: Colors.cyan),
                        title: Text(
                          topic,
                          style: const TextStyle(color: Colors.white),
                        ),
                        trailing: const Icon(Icons.open_in_new,
                            color: Colors.cyan),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => QuestionScreen(
                                topic: topic,
                                categoryIndex: index,
                                topicIndex: item["topics"].indexOf(topic),
                              ),
                            ),
                          );
                        },
                      );
                    }).toList(),
                  )
              ],
            ),
          );
        },
      ),
    );
  }
}
