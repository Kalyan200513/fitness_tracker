import 'package:flutter/material.dart';

void main() => runApp(const FitnessApp());

class FitnessApp extends StatelessWidget {
  const FitnessApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.green), // Green theme for fitness
      home: const TrackerInputScreen(),
    );
  }
}

// --- SCREEN 1: THE INPUT PAGE ---
class TrackerInputScreen extends StatefulWidget {
  const TrackerInputScreen({super.key});
  @override
  State<TrackerInputScreen> createState() => _TrackerInputScreenState();
}

class _TrackerInputScreenState extends State<TrackerInputScreen> {
  final TextEditingController goalController = TextEditingController();
  String activityLevel = 'Moderate'; // For Radio Button
  bool isCommitted = false;          // For Checkbox

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('FitTrack: Set Your Goal')),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. TEXTFIELD
            TextField(
              controller: goalController,
              decoration: const InputDecoration(
                labelText: 'Enter Target (e.g., Weight Loss, 10k Steps)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 25),
            
            // 2. RADIO BUTTONS
            const Text("Daily Activity Level:", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            RadioListTile(
              title: const Text("Sedentary (Little to no exercise)"),
              value: "Sedentary",
              groupValue: activityLevel,
              onChanged: (val) => setState(() => activityLevel = val.toString()),
            ),
            RadioListTile(
              title: const Text("Moderate (3-5 days/week exercise)"),
              value: "Moderate",
              groupValue: activityLevel,
              onChanged: (val) => setState(() => activityLevel = val.toString()),
            ),

            const SizedBox(height: 15),

            // 3. CHECKBOX
            CheckboxListTile(
              title: const Text("I pledge to track my progress daily"),
              value: isCommitted,
              onChanged: (val) => setState(() => isCommitted = val!),
            ),

            const SizedBox(height: 30),

            // 4. SUBMIT BUTTON
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(220, 50),
                  backgroundColor: Colors.green,
                ),
                onPressed: () {
                  // Input Validation Rule
                  if (isCommitted && goalController.text.isNotEmpty) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => TargetResultScreen(
                          goal: goalController.text,
                          level: activityLevel,
                        ),
                      ),
                    );
                  } else {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Please fill the goal and accept the pledge!")),
                    );
                  }
                },
                child: const Text('Generate Fitness Plan', style: TextStyle(color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// --- SCREEN 2: THE OUTPUT PAGE ---
class TargetResultScreen extends StatelessWidget {
  final String goal;
  final String level;

  const TargetResultScreen({super.key, required this.goal, required this.level});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Your Dashboard Summary')),
      body: Center(
        child: Container(
          margin: const EdgeInsets.all(20),
          padding: const EdgeInsets.all(25),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.green, width: 2),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.fitness_center, size: 50, color: Colors.green),
              const SizedBox(height: 15),
              Text('Target Set: $goal', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 10),
              Text('Current Activity Focus: $level Profile', style: const TextStyle(fontSize: 16)),
              const SizedBox(height: 20),
              const Text(
                'Status: Plan Active 🏁', 
                style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: Colors.grey[300]),
                onPressed: () => Navigator.pop(context),
                child: const Text('Modify Goals', style: TextStyle(color: Colors.black)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}