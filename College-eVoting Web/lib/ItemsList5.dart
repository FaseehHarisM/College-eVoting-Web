import 'package:flutter/material.dart';

import 'Student_send_complaint.dart';

class ItemsList5 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    double boxWidth = MediaQuery.of(context).size.width * 0.9; // 90% of screen width
    double boxHeight = MediaQuery.of(context).size.height * 0.38; // 30% of screen height

    return Scaffold(
      backgroundColor: Color(0xFFFCFAF8),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Image Box (F1.jpg) with Rounded Corners
            Container(
              width: boxWidth,
              height: boxHeight,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(15.0), // Rounded corners
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    spreadRadius: 3.0,
                    blurRadius: 5.0,
                  ),
                ],
                image: DecorationImage(
                  image: AssetImage('assets/F5.jpg'),
                  fit: BoxFit.cover, // Ensures the image fills the box properly
                ),
              ),
            ),
            SizedBox(height: 20.0),

            // VIEW Button with Rounded Corners
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => SendComplaintScreen()),
                );
              },

              child: Container(
                width: boxWidth * 0.6,
                padding: EdgeInsets.symmetric(vertical: 10.0),
                decoration: BoxDecoration(
                  color: Colors.black,
                  borderRadius: BorderRadius.circular(30.0), // Rounded corners
                ),
                child: Center(
                  child: Text(
                    "SEND",
                    style: TextStyle(
                      color: Colors.white,
                      fontFamily: "Lato", // Use the defined font family
                      fontWeight: FontWeight.w900,
                      fontSize: 20.0,
                      // fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
