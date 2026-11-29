import 'package:flutter/material.dart';

class CustomAgeWieghtContainer extends StatefulWidget {
  const CustomAgeWieghtContainer({
    super.key,
    required this.text,
    required this.onChanged,
  });
  final String text;
  final Function(double) onChanged;
  // final double value;

  @override
  State<CustomAgeWieghtContainer> createState() =>
      _CustomAgeWieghtContainerState();
}

class _CustomAgeWieghtContainerState extends State<CustomAgeWieghtContainer> {
  // final IconData icon;
  double v = 10;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.all(20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: Color(0xff24263B),
        ),
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Text(
              "${widget.text}",
              style: TextStyle(
                fontSize: 30,
                color: Color(0xff8B8C9E),
                fontWeight: .bold,
              ),
            ),
            Text(
              "${v.floor()}",
              style: TextStyle(
                fontSize: 35,
                color: Colors.white,
                fontWeight: .bold,
              ),
            ),
            Row(
              mainAxisAlignment: .spaceBetween,
              children: [
                InkWell(
                  onTap: () {
                    setState(() {
                      v++;
                    });
                    widget.onChanged(v);
                  },
                  child: Container(
                    padding: EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(360),
                      color: Color(0xff8B8C9E),
                    ),
                    child: Icon(Icons.add, color: Colors.white, size: 30),
                  ),
                ),
                InkWell(
                  onTap: () {
                    setState(() {
                      if (v > 0) {
                        v--;
                      }
                    });
                    widget.onChanged(v);
                  },
                  child: Container(
                    padding: EdgeInsets.all(15),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(360),
                      color: Color(0xff8B8C9E),
                    ),
                    child: Icon(Icons.remove, color: Colors.white, size: 30),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
