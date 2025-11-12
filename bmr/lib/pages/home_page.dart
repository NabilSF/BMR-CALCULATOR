import 'package:flutter/material.dart';
import '../widgets/input_fields.dart';

class BMRPage extends StatefulWidget {
  const BMRPage({super.key});

  @override
  State<BMRPage> createState() => _BMRPageState();
}

class _BMRPageState extends State<BMRPage> {
  final TextEditingController heightCtrl = TextEditingController();
  final TextEditingController weightCtrl = TextEditingController();
  final TextEditingController ageCtrl = TextEditingController();

  String gender = 'male';
  double? bmrResult;

  void hitungBMR() {
    final double? height = double.tryParse(heightCtrl.text);
    final double? weight = double.tryParse(weightCtrl.text);
    final double? age = double.tryParse(ageCtrl.text);

    if (height == null || weight == null || age == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Mohon isi semua field dengan benar")),
      );
      return;
    }

    double bmr = 0;
    if (gender == 'male') {
      bmr = 88.362 + (13.397 * weight) + (4.799 * height) - (5.677 * age);
    } else {
      bmr = 447.593 + (9.247 * weight) + (3.098 * height) - (4.330 * age);
    }

    setState(() {
      bmrResult = bmr;
    });
  }

  @override
  Widget build(BuildContext context) {
    final activityLevels = [
      {"label": "Sedentary (little or no exercise)", "factor": 1.2},
      {"label": "Exercise 1–3 times/week", "factor": 1.375},
      {"label": "Exercise 4–5 times/week", "factor": 1.465},
      {"label": "Daily/intense exercise 3–4x/week", "factor": 1.55},
      {"label": "Intense exercise 6–7x/week", "factor": 1.725},
      {"label": "Very intense exercise / physical job", "factor": 1.9},
    ];

    return Scaffold(
      backgroundColor: const Color(0xFF0A0E21),
      appBar: AppBar(
        backgroundColor: const Color(0xFF0A0E21),
        title: const Text("BMR CALCULATOR",
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // === Gender Card ===
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _genderCard("MALE", Icons.male, gender == 'male', () {
                    setState(() => gender = 'male');
                  }),
                  _genderCard("FEMALE", Icons.female, gender == 'female', () {
                    setState(() => gender = 'female');
                  }),
                ],
              ),
              const SizedBox(height: 20),

              // === Input Cards ===
              _inputCard("HEIGHT (cm)", heightCtrl),
              const SizedBox(height: 10),
              _inputCard("WEIGHT (kg)", weightCtrl),
              const SizedBox(height: 10),
              _inputCard("AGE (years)", ageCtrl),

              const SizedBox(height: 30),

              // === Calculate Button ===
              SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  onPressed: hitungBMR,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white, // putih
                    foregroundColor: Colors.blue, // teks biru
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    "CALCULATE",
                    style: TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // === Hasil ===
              if (bmrResult != null)
                _resultCard(bmrResult!, activityLevels),
            ],
          ),
        ),
      ),
    );
  }

  // Widget gender card
  Widget _genderCard(
      String label, IconData icon, bool active, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 140,
        height: 140,
        decoration: BoxDecoration(
          color: active ? Colors.blueAccent : const Color(0xFF1D1E33),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 70, color: Colors.white),
            const SizedBox(height: 8),
            Text(
              label,
              style: const TextStyle(
                  color: Colors.white, fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  // Widget input card
  Widget _inputCard(String label, TextEditingController controller) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1D1E33),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Text(label,
              style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 16,
                  fontWeight: FontWeight.w600)),
          const SizedBox(height: 10),
          InputField(
              controller: controller,
              label: "", // biar label di luar, bukan di TextField
          ),
        ],
      ),
    );
  }

  // Widget hasil
  Widget _resultCard(double bmr, List<Map<String, dynamic>> activityLevels) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFF1D1E33),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const Text("Your Result",
              style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold)),
          const SizedBox(height: 15),
          Text(
            "BMR = ${bmr.toStringAsFixed(0)} Calories/day",
            style: const TextStyle(
                color: Colors.greenAccent,
                fontSize: 22,
                fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 15),
          const Text("Daily calorie needs based on activity level:",
              style: TextStyle(color: Colors.white70, fontSize: 14)),
          const SizedBox(height: 10),

          // Table
          Table(
            border: TableBorder.all(color: Colors.white24),
            columnWidths: const {
              0: FlexColumnWidth(2),
              1: FlexColumnWidth(1),
            },
            children: [
              const TableRow(
                decoration: BoxDecoration(color: Color(0xFF111328)),
                children: [
                  Padding(
                    padding: EdgeInsets.all(8),
                    child: Text("Activity Level",
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                  Padding(
                    padding: EdgeInsets.all(8),
                    child: Text("Calories",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
              for (var level in activityLevels)
                TableRow(
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: Text(level["label"] as String,
                          style: const TextStyle(color: Colors.white70)),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: Text(
                        (bmr * (level["factor"] as double)).toStringAsFixed(0),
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
          const SizedBox(height: 15),
          const Text(
            "Exercise: 15–30 min elevated heart rate activity.\n"
            "Intense: 45–120 min elevated heart rate activity.\n"
            "Very intense: 2+ hours elevated heart rate activity.",
            style: TextStyle(color: Colors.white54, fontSize: 12),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}
