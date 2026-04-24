import 'package:flutter/material.dart';
import 'Candidate_view_other_candidates.dart';

class CList5 extends StatefulWidget {
  @override
  _CList5State createState() => _CList5State();
}

class _CList5State extends State<CList5> {
  bool CshowOcand = false; // State to toggle visibility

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
                    image: AssetImage('assets/F7.jpg'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SizedBox(height: 20.0),

              // VIEW Button (toggles visibility)
              GestureDetector(
                onTap: () {
                  setState(() {
                    CshowOcand = !CshowOcand; // Toggle visibility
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

              // Show CandidateViewOtherCandidates only when CshowOcand is true
              if (CshowOcand)
                Padding(
                  padding: EdgeInsets.only(top: 20.0),
                  child: SizedBox(
                    width: boxWidth,
                    height: boxHeight,
                    child: CandidateViewOtherCandidates(),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
