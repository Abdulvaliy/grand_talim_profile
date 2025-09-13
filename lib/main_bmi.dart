import 'package:flutter/material.dart';

void main() {
  runApp(const MyProfile());
}

class MyProfile extends StatelessWidget {
  const MyProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(home: AsosiySahifa());
  }
}

class AsosiySahifa extends StatefulWidget {
  const AsosiySahifa({super.key});

  @override
  State<AsosiySahifa> createState() => _AsosiySahifaState();
}

class _AsosiySahifaState extends State<AsosiySahifa> {
  /// O'zgaruvchilar shu yerda yoziladi
  final ageController = TextEditingController();
  final heightController = TextEditingController();
  final weightController = TextEditingController();

  double bmi = 0;
  String message = "";

  void calculateBMI() {
    final age = double.tryParse(ageController.text) ?? 0;
    final height = double.tryParse(heightController.text) ?? 1;
    final weight = double.tryParse(weightController.text) ?? 0;
    // TODO funksiyani shu yerga yozing
  }

  @override
  Widget build(BuildContext context) {
    bmi = 65 / 14;
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: Colors.grey[200],
        body: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "BMI Calculator",
                style: TextStyle(
                  fontSize: 32.0,
                  fontWeight: FontWeight.bold,
                  color: Colors.blue,
                ),
              ),

              /// Main Card
              Container(
                margin: EdgeInsets.all(16.0),
                padding: EdgeInsets.all(20.0),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24.0),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Text(
                          "Age",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(width: 32.0),
                        Expanded(
                          child: TextField(
                            controller: ageController,
                            decoration: InputDecoration(
                              hintText: "Enter your age",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12.0),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 32.0),

                    Row(
                      children: [
                        Text(
                          "Height\n(cm)",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(width: 32.0),
                        Expanded(
                          child: TextField(
                            controller: heightController,
                            keyboardType: TextInputType.number,
                            decoration: InputDecoration(
                              hintText: "Enter your height",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12.0),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    Text(bmi.toStringAsFixed(2)),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
