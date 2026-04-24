import 'package:flutter/material.dart';
import 'Student_view_post.dart';

class ItemsList8 extends StatefulWidget {
  @override
  _ItemsList8State createState() => _ItemsList8State();
}

class _ItemsList8State extends State<ItemsList8> {
  bool showPost = false; // State to toggle the result view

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
              // Image Box (F9.jpg) with Rounded Corners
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
                    image: AssetImage('assets/F9.jpg'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SizedBox(height: 30.0),

              // VIEW POST Button
              GestureDetector(
                onTap: () {
                  setState(() {
                    showPost = !showPost; // Toggle state
                    print("Button clicked, showPost: $showPost"); // Debugging statement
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
                      "VIEW POST",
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

              // Display student_view_post() only when showPost is true
              if (showPost)
                Padding(
                  padding: EdgeInsets.only(top: 20.0),
                  child: Container(
                    width: boxWidth,
                    height: boxHeight,
                    child: student_view_post(), // Display result widget
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
