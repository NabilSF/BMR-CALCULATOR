import 'package:flutter/material.dart';

class ResultPage extends StatelessWidget {
  final double bmr;

  const ResultPage({super.key, required this.bmr});

  @override
  Widget build(BuildContext context) {
    final activityLevels = [
      {"label": "Sedentary (little or no exercise)", "factor": 1.2},
      {"label": "Exercise 1–3 times/week", "factor": 1.375},
      {"label": "Exercise 4–5 times/week", "factor": 1.465},
      {"label": "Daily/intense exercise 3–4x/week", "factor": 1.55},
      {"label": "Intense exercise 6–7x/week", "factor": 1.725},
      {"label": "Very intense exercise or physical job", "factor": 1.9},
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF0A0E21),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0E21),
        title: const Text(
          'Your Result',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFF1D1E33),
                borderRadius: BorderRadius.circular(15),
              ),
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  Text(
                    "BMR = ${bmr.toStringAsFixed(0)} Calories/day",
                    style: const TextStyle(
                      color: Colors.greenAccent,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    "Daily calorie needs based on activity level:",
                    style: TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                  const SizedBox(height: 15),
                  Table(
                    border: TableBorder.all(color: Colors.white24),
                    columnWidths: const {
                      0: FlexColumnWidth(2),
                      1: FlexColumnWidth(1),
                    },
                    children: [
                      const TableRow(
                        decoration:
                            BoxDecoration(color: Color(0xFF111328)),
                        children: [
                          Padding(
                            padding: EdgeInsets.all(8),
                            child: Text(
                              "Activity Level",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.all(8),
                            child: Text(
                              "Calories",
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        ],
                      ),
                      for (var level in activityLevels)
                        TableRow(
                          children: [
                            Padding(
                              padding: const EdgeInsets.all(8),
                              child: Text(
                                level["label"] as String,
                                style:
                                    const TextStyle(color: Colors.white70),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(8),
                              child: Text(
                                (bmr * (level["factor"] as double))
                                    .toStringAsFixed(0),
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold),
                              ),
                            ),
                          ],
                        ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    "Exercise: 15–30 min elevated heart rate activity.\n"
                    "Intense: 45–120 min elevated heart rate activity.\n"
                    "Very intense: 2+ hours elevated heart rate activity.",
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white54, fontSize: 13),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.white,
                  foregroundColor: Colors.blue,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  "RE-CALCULATE",
                  style:
                      TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
