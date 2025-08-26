import 'package:flutter/material.dart';

import 'ResultScreen.dart';

class BMIScreen extends StatefulWidget {
  @override
  State<BMIScreen> createState() => _BMIScreenState();
}

class _BMIScreenState extends State<BMIScreen> {
  double height = 170; // cm
  double weight = 65; // kg

  double calculateBMI(double weight, double height) {
    double heightInMeters = height / 100;
    return weight / (heightInMeters * heightInMeters);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("BMI Calculator"),
        centerTitle: true,
        backgroundColor: Colors.teal,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              /// HEADER
              Container(
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.teal.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    Text(
                      "Adjust your height & weight to calculate BMI",
                      style: TextStyle(color: Colors.grey[700], fontSize: 16),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),

              SizedBox(height: 25),

              /// HEIGHT CARD
              Card(
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 25,
                    horizontal: 18,
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.height, color: Colors.teal, size: 28),
                          SizedBox(width: 8),
                          Text(
                            "Height",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Text(
                        "${height.toStringAsFixed(1)} cm",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.teal,
                        ),
                      ),
                      SliderTheme(
                        data: SliderTheme.of(context).copyWith(
                          activeTrackColor: Colors.teal,
                          inactiveTrackColor: Colors.teal.shade100,
                          thumbColor: Colors.teal,
                          valueIndicatorColor: Colors.teal,
                          thumbShape: RoundSliderThumbShape(
                            enabledThumbRadius: 12,
                          ),
                          overlayShape: RoundSliderOverlayShape(
                            overlayRadius: 24,
                          ),
                        ),
                        child: Slider(
                          value: height,
                          min: 100,
                          max: 220,
                          divisions: 120,
                          label: "${height.round()} cm",
                          onChanged: (value) => setState(() => height = value),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 20),

              /// WEIGHT CARD
              Card(
                elevation: 5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    vertical: 25,
                    horizontal: 18,
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.monitor_weight,
                            color: Colors.teal,
                            size: 28,
                          ),
                          SizedBox(width: 8),
                          Text(
                            "Weight",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Text(
                        "${weight.toStringAsFixed(1)} kg",
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Colors.teal,
                        ),
                      ),
                      SliderTheme(
                        data: SliderTheme.of(context).copyWith(
                          activeTrackColor: Colors.teal,
                          inactiveTrackColor: Colors.teal.shade100,
                          thumbColor: Colors.teal,
                          valueIndicatorColor: Colors.teal,
                          thumbShape: RoundSliderThumbShape(
                            enabledThumbRadius: 12,
                          ),
                          overlayShape: RoundSliderOverlayShape(
                            overlayRadius: 24,
                          ),
                        ),
                        child: Slider(
                          value: weight,
                          min: 30,
                          max: 150,
                          divisions: 120,
                          label: "${weight.round()} kg",
                          onChanged: (value) => setState(() => weight = value),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              SizedBox(height: 30),

              /// BUTTON
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    double bmi = calculateBMI(weight, height);
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => BMIResultScreen(bmi: bmi),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    padding: EdgeInsets.symmetric(vertical: 18),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    elevation: 4,
                  ),
                  child: Text(
                    "CALCULATE BMI",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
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
