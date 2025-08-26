import 'package:flutter/material.dart';

class BMIResultScreen extends StatelessWidget {
  final double bmi;

  BMIResultScreen({required this.bmi});

  // Returns category, description, color, and emoji
  Map<String, dynamic> getBMIDetails(double bmi) {
    if (bmi < 18.5) {
      return {
        'category': "Underweight",
        'color': Colors.lightBlue,
        'emoji': '⚠️',
        'desc': "You are below the healthy range. Consider a balanced diet.",
      };
    } else if (bmi < 24.9) {
      return {
        'category': "Normal",
        'color': Colors.green,
        'emoji': '✅',
        'desc': "Great job! You’re within the healthy weight range.",
      };
    } else if (bmi < 29.9) {
      return {
        'category': "Overweight",
        'color': Colors.orange,
        'emoji': '⚠️',
        'desc': "You are above the healthy range. Consider exercise & diet.",
      };
    } else {
      return {
        'category': "Obese",
        'color': Colors.red,
        'emoji': '🚨',
        'desc':
            "You are significantly above the healthy range. Consult a doctor.",
      };
    }
  }

  @override
  Widget build(BuildContext context) {
    final details = getBMIDetails(bmi);

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Your BMI Result"),
        centerTitle: true,
        backgroundColor: Colors.teal,
        elevation: 0,
      ),
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [details['color'].withOpacity(0.15), Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              /// Emoji / Icon
              Text(details['emoji'], style: TextStyle(fontSize: 70)),

              SizedBox(height: 20),

              /// BMI Number
              Text(
                "BMI: ${bmi.toStringAsFixed(1)}",
                style: TextStyle(
                  fontSize: 42,
                  fontWeight: FontWeight.bold,
                  color: details['color'],
                ),
              ),

              SizedBox(height: 10),

              /// Category
              Text(
                details['category'],
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  color: Colors.teal[800],
                ),
              ),

              SizedBox(height: 20),

              /// Description Card
              Card(
                elevation: 6,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Text(
                    details['desc'],
                    style: TextStyle(fontSize: 18, color: Colors.grey[800]),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),

              SizedBox(height: 30),

              /// Back Button
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => Navigator.pop(context),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    padding: EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 4,
                  ),
                  child: Text(
                    "Back to Calculator",
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// BMI Calculation Method
double calculateBMI(double weight, double heightCm) {
  double heightM = heightCm / 100;
  return weight / (heightM * heightM);
}
