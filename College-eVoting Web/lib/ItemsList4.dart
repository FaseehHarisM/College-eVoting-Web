import 'package:flutter/material.dart';
import 'package:evottingg/Student_view_result.dart'; // Import the results widget

class ItemsList4 extends StatefulWidget {
  @override
  _ItemsList4State createState() => _ItemsList4State();
}

class _ItemsList4State extends State<ItemsList4> {
  bool showResult = false; // State to toggle the result view

  @override
  Widget build(BuildContext context) {
    double boxWidth = MediaQuery.of(context).size.width * 0.9; // 90% of screen width
    double boxHeight = MediaQuery.of(context).size.height * 0.38; // 38% of screen height

    return Scaffold(
      backgroundColor: Color(0xFFFCFAF8),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Image Box with Rounded Corners
              Container(
                width: boxWidth,
                height: boxHeight,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15.0),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.withOpacity(0.2),
                      spreadRadius: 3.0,
                      blurRadius: 5.0,
                    ),
                  ],
                  image: DecorationImage(
                    image: AssetImage('assets/F4.jpg'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SizedBox(height: 30.0),

              // VIEW Button
              GestureDetector(
                onTap: () {
                  setState(() {
                    showResult = !showResult;
                    print("Button clicked, showResult: $showResult"); // Debugging statement
                  });
                },
                child: Container(
                  width: boxWidth * 0.6,
                  padding: EdgeInsets.symmetric(vertical: 10.0),
                  decoration: BoxDecoration(
                    color: Colors.black,
                    borderRadius: BorderRadius.circular(30.0),
                  ),
                  child: Center(
                    child: Text(
                      "VIEW",
                      style: TextStyle(
                        color: Colors.white,
                        fontFamily: "Lato",
                        fontWeight: FontWeight.w900,
                        fontSize: 20.0,
                      ),
                    ),
                  ),
                ),
              ),

              // Show student_view_result2() only when showResult is true
              if (showResult)
                Padding(
                  padding: EdgeInsets.only(top: 20.0),
                  child: Container(
                    width: boxWidth,
                    height: boxHeight,
                    child: student_view_result2(), // Using the result widget
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
