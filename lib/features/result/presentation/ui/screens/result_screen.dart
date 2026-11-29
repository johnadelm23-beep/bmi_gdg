import 'package:bmi/features/home/presentation/ui/screens/home_screen.dart';
import 'package:flutter/material.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key, required this.bmi});
  final double bmi;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        leading: InkWell(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(Icons.arrow_back_ios, color: Colors.white),
        ),
        backgroundColor: Color(0xff24263B),
        title: Text(
          "BMI Calculator",
          style: TextStyle(
            fontSize: 30,
            fontWeight: .bold,
            color: Color(0xff8B8C9E),
          ),
        ),
        centerTitle: true,
      ),
      backgroundColor: Color.fromARGB(255, 30, 32, 49),

      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 21),
        child: Column(
          spacing: 10,
          crossAxisAlignment: .start,
          children: [
            Text(
              "Your Result",
              style: TextStyle(
                fontSize: 35,
                color: Colors.white,
                fontWeight: .bold,
              ),
            ),
            Container(
              width: double.infinity,
              height: 580,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Color(0xff333244),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: .center,
                  children: [
                    Text(
                      getBmi(bmi),
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: .bold,
                        color: getColor(getBmi(bmi)),
                      ),
                    ),
                    SizedBox(height: 20),
                    Text(
                      bmi.toStringAsFixed(1),
                      style: TextStyle(
                        fontSize: 45,
                        fontWeight: .bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      getAdvice(bmi),
                      textAlign: .center,
                      style: TextStyle(fontSize: 30, color: Colors.white),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomSheet: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (c) => HomeScreen()),
          );
        },
        child: Container(
          width: double.infinity,
          height: 100,
          color: Color(0xffE83D67),
          child: Center(
            child: Text(
              "Re - Calculate",
              style: TextStyle(
                fontSize: 35,
                fontWeight: .bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

Color getColor(String bmi) {
  switch (bmi) {
    case "Underweight":
      return Colors.blue;
    case "Normal":
      return Colors.green;
    case "Overweight":
      return Colors.orange;
    case "Obesity Class I":
      return Colors.deepOrange;
    case "Obesity Class II":
      return Colors.red;
    case "Obesity Class III":
      return Color(0xFFDC2626);
    default:
      return Colors.white;
  }
}

String getBmi(double bmi) {
  if (bmi < 18.5) {
    return "Underweight";
  } else if (bmi > 18.5 && bmi < 24.9) {
    return "Normal";
  } else if (bmi > 25 && bmi < 29.90) {
    return "Overweight";
  } else if (bmi > 30 && bmi < 34.9) {
    return "Obesity Class I";
  } else if (bmi > 35 && bmi < 39.9) {
    return "Obesity Class II";
  } else if (bmi > 40) {
    return "Obesity Class III";
  } else {
    return " ";
  }
}

String getAdvice(double bmi) {
  if (bmi < 18.5) {
    return "Consider eating balanced, nutritious meals and consult a healthcare professional if weight loss is unexplained.";
  } else if (bmi > 18.5 && bmi < 24.9) {
    return "Maintain balanced nutrition, regular physical activity and healthy sleep.";
  } else if (bmi > 25 && bmi < 29.90) {
    return "Consider gradual lifestyle changes, regular activity and balanced meals.";
  } else if (bmi > 30 && bmi < 34.9) {
    return "Consider consulting a healthcare professional to discuss sustainable health strategies.";
  } else if (bmi > 35 && bmi < 39.9) {
    return "Professional guidance may help assess health risks and suitable lifestyle changes.";
  } else if (bmi > 40) {
    return "Seek professional guidance for a comprehensive health assessment and support.";
  } else {
    return " ";
  }
}
