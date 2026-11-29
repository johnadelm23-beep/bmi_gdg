import 'dart:math' as math;
import 'package:bmi/core/widgets/custom_age_wieght_container.dart';
import 'package:bmi/core/widgets/custom_gender_container.dart';
import 'package:bmi/features/result/presentation/ui/screens/result_screen.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  double valueSlider = 60;
  double weight = 0;
  bool isFemale = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color.fromARGB(255, 30, 32, 49),
      appBar: AppBar(
        backgroundColor: Color(0xff24263B),
        title: Text(
          "BMI Calculator",
          style: TextStyle(
            fontSize: 30,
            color: Color(0xff8B8C9E),
            fontWeight: .bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 21),
        child: Column(
          spacing: 20,
          children: [
            Row(
              spacing: 10,
              children: [
                Expanded(
                  child: CustomGenderContainer(
                    text: "Male",
                    color: isFemale ? Color(0xff24263B) : Color(0xffE83D67),
                    icon: Icons.male,
                    onTap: () {
                      setState(() {
                        if (isFemale) {
                          isFemale = false;
                        }
                      });
                    },
                  ),
                ),
                Expanded(
                  child: CustomGenderContainer(
                    text: "Female",
                    color: isFemale ? Color(0xffE83D67) : Color(0xff24263B),
                    icon: Icons.female,
                    onTap: () {
                      setState(() {
                        if (!isFemale) {
                          isFemale = true;
                        }
                      });
                    },
                  ),
                ),
              ],
            ),

            Container(
              padding: EdgeInsets.symmetric(vertical: 20, horizontal: 20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: Color(0xff333244),
              ),
              child: Column(
                children: [
                  Text(
                    "Height",
                    style: TextStyle(
                      fontSize: 25,
                      color: Color(0xff8B8C9E),
                      fontWeight: .bold,
                    ),
                  ),
                  Text.rich(
                    TextSpan(
                      children: [
                        TextSpan(
                          text: "${valueSlider.floor()}",
                          style: TextStyle(
                            fontSize: 40,
                            color: Colors.white,
                            fontWeight: .bold,
                          ),
                        ),
                        TextSpan(
                          text: "cm",
                          style: TextStyle(fontSize: 25, color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                  Slider(
                    activeColor: Color(0xffE83D67),
                    min: 50,
                    max: 200,
                    value: valueSlider,
                    onChanged: (v) {
                      setState(() {
                        valueSlider = v;

                        // print(valueSlider);
                      });
                    },
                  ),
                ],
              ),
            ),
            Row(
              spacing: 20,
              children: [
                CustomAgeWieghtContainer(
                  text: "Age",
                  onChanged: (double age) {
                    setState(() {});
                  },
                ),
                CustomAgeWieghtContainer(
                  text: "Weight",
                  onChanged: (double w) {
                    setState(() {
                      weight = w;
                      print(weight);
                    });
                  },
                ),
              ],
            ),
          ],
        ),
      ),
      bottomSheet: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (c) =>
                  ResultScreen(bmi: (weight / math.pow(valueSlider / 100, 2))),
            ),
          );
        },
        child: Container(
          width: double.infinity,
          height: 100,
          color: Color(0xffE83D67),
          child: Center(
            child: Text(
              "Calculate",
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
