import 'package:flutter/material.dart';
import 'Student_view_own_candidate.dart';

class ItemsList9 extends StatefulWidget {
  @override
  _ItemsList9State createState() => _ItemsList9State();
}

class _ItemsList9State extends State<ItemsList9> {
  bool showOCand = false; // State to toggle the result view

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
              // Image Box (F1.jpg) with Rounded Corners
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
                    image: AssetImage('assets/F10.jpg'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SizedBox(height: 30.0),

              // VIEW Button
              GestureDetector(
                onTap: () {
                  setState(() {
                    showOCand = !showOCand;
                    print("Button clicked, showCand: $showOCand"); // Debugging statement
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

              // Show StudentViewOwnCandidates only when showOCand is true
              if (showOCand)
                Padding(
                  padding: EdgeInsets.only(top: 20.0),
                  child: Container(
                    width: boxWidth,
                    height: boxHeight,
                    child: StudentViewOwnCandidates(),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
