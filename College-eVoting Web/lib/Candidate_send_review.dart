// import 'package:flutter/material.dart';
// import 'package:evottingg/animation/animations.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import 'package:flutter/services.dart';
//
// import 'cmain1.dart';
// import 'constant3.dart';
//
// void main() {
//   runApp(MaterialApp(
//     debugShowCheckedModeBanner: false,
//     theme: ThemeData.light(), // Light theme
//     home: CSendReviewScreen(),
//   ));
// }
//
// class CSendReviewScreen extends StatefulWidget {
//   CSendReviewScreen({Key? key}) : super(key: key);
//
//   @override
//   State<CSendReviewScreen> createState() => _CSendReviewScreenState();
// }
//
// class _CSendReviewScreenState extends State<CSendReviewScreen> {
//   final feature = ["SEND REVIEW"];
//
//   int i = 0;
//   final reviewController = TextEditingController();
//   String reviewErrorText = "";
//
//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.of(context).size.width;
//     final height = MediaQuery.of(context).size.height;
//     return SafeArea(
//       child: GestureDetector(
//         onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
//         child: Scaffold(
//           backgroundColor: Colors.white,
//           body: SingleChildScrollView(
//             child: Column(
//               children: [
//                 Container(
//                   margin: EdgeInsets.all(25),
//                   child: Column(
//                     children: [
//                       Row(
//                         children: [
//                           IconButton(
//                             icon: Icon(Icons.arrow_back, color: Colors.black),
//                             onPressed: () => Navigator.pop(context),
//                           ),
//                           Expanded(
//                             child: Container(
//                               height: height / 19,
//                               child: TopAnime(
//                                 2,
//                                 5,
//                                 child: ListView.builder(
//                                   itemCount: feature.length,
//                                   scrollDirection: Axis.horizontal,
//                                   itemBuilder: (BuildContext context, int index) {
//                                     return GestureDetector(
//                                       onTap: () {
//                                         setState(() {
//                                           i = index;
//                                         });
//                                       },
//                                       child: Column(
//                                         children: [
//                                           Padding(
//                                             padding: const EdgeInsets.symmetric(horizontal: 20),
//                                             child: Text(
//                                               feature[index],
//                                               style: TextStyle(
//                                                 fontFamily: "Lato",
//                                                 color: i == index ? Colors.black : Colors.grey,
//                                                 fontSize: 15,
//                                                 fontWeight: FontWeight.bold,
//                                               ),
//                                             ),
//                                           ),
//                                           SizedBox(height: 8),
//                                           i == index
//                                               ? Container(
//                                             height: 3,
//                                             width: width / 9,
//                                             color: Colors.black,
//                                           )
//                                               : Container(),
//                                         ],
//                                       ),
//                                     );
//                                   },
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                       SizedBox(height: 50),
//                       Container(
//                         padding: EdgeInsets.only(left: 15),
//                         width: width,
//                         child: TopAnime(
//                           1,
//                           20,
//                           curve: Curves.fastOutSlowIn,
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 "Submit Your,",
//                                 style: TextStyle(
//                                   fontSize: 40,
//                                   fontFamily: "Lato",
//                                   color: Colors.black,
//                                 ),
//                               ),
//                               Text(
//                                 "Review",
//                                 style: TextStyle(
//                                   fontSize: 40,
//                                   fontFamily: "Lato",
//                                   fontWeight: FontWeight.bold,
//                                   color: Colors.black,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                       SizedBox(height: height / 14),
//                       Column(
//                         children: [
//                           Container(
//                             width: width / 1.2,
//                             height: height / 3.10,
//                             child: TopAnime(
//                               1,
//                               15,
//                               curve: Curves.easeInExpo,
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   TextField(
//                                     controller: reviewController,
//                                     cursorColor: Colors.black,
//                                     style: TextStyle(color: Colors.black, fontFamily: "Lato"),
//                                     showCursor: true,
//                                     decoration: kTextFiledInputDecoration3.copyWith(
//                                       errorText: reviewErrorText,
//                                       fillColor: Colors.grey.withOpacity(0.4),
//                                       filled: true,
//                                       hintStyle: TextStyle(color: Colors.white),
//                                       border: OutlineInputBorder(
//                                         borderRadius: BorderRadius.circular(10),
//                                       ),
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ],
//                       )
//                     ],
//                   ),
//                 ),
//                 TopAnime(
//                   2,
//                   42,
//                   curve: Curves.fastOutSlowIn,
//                   child: Container(
//                     height: height / 6,
//                     child: Stack(
//                       children: [
//                         Padding(
//                           padding: const EdgeInsets.only(top: 43),
//                           child: Container(height: height / 9, color: Colors.grey.withOpacity(0.4)),
//                         ),
//                         Positioned(
//                           left: 280,
//                           top: 10,
//                           child: GestureDetector(
//                             onTap: () async {
//                               if (reviewController.text.isEmpty) {
//                                 setState(() {
//                                   reviewErrorText = "Please Enter a Review";
//                                 });
//                               } else {
//                                 SharedPreferences p = await SharedPreferences.getInstance();
//                                 p.setString("review", reviewController.text);
//                                 Navigator.push(context, MaterialPageRoute(builder: (context) => MyApp_Cand()));
//                               }
//                             },
//                             child: Container(
//                               decoration: BoxDecoration(
//                                 color: Colors.black,
//                                 borderRadius: BorderRadius.circular(20),
//                               ),
//                               width: width / 4,
//                               height: height / 12,
//                               child: Icon(
//                                 Icons.arrow_forward,
//                                 size: 35,
//                                 color: Colors.white,
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                 )
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'package:evottingg/animation/animations.dart';
import 'cmain1.dart'; // Ensure this file exports the view reply widget

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData.light(),
    home: CSendReviewScreen(),
  ));
}

class CSendReviewScreen extends StatefulWidget {
  @override
  State<CSendReviewScreen> createState() => _CSendReviewScreenState();
}

class _CSendReviewScreenState extends State<CSendReviewScreen> {
  final feature = ["SEND REVIEW"];
  int i = 0;
  final reviewController = TextEditingController();
  String errorText = "";

  // Boolean to toggle the reply view
  // bool showReply = false;

  Future<void> _sendreview(String review) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? lid = prefs.getString("lid");
    String? url = prefs.getString("url");

    if (review.isEmpty) {
      setState(() {
        errorText = "Please enter a Review";
      });
      return;
    }

    var response = await http.post(
      Uri.parse("$url/candidate_send_review"),
      body: {"rev": review, "lid": lid},
    );

    var jsonData = json.decode(response.body);
    if (jsonData["status"] == "ok") {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => MyApp_Cand()),
      );
    } else {
      setState(() {
        errorText = "Failed to send review. Try again.";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return SafeArea(
      child: GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: Scaffold(
          backgroundColor: Colors.white,
          body: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  margin: EdgeInsets.all(25),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          IconButton(
                            icon: Icon(Icons.arrow_back, color: Colors.black),
                            onPressed: () {
                              Navigator.pop(context);
                            },
                          ),
                          Container(
                            height: height / 19,
                            width: width / 2,
                            child: TopAnime(
                              2,
                              5,
                              child: ListView.builder(
                                itemCount: feature.length,
                                scrollDirection: Axis.horizontal,
                                itemBuilder: (context, index) {
                                  return GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        i = index;
                                      });
                                    },
                                    child: Column(
                                      children: [
                                        Padding(
                                          padding: EdgeInsets.symmetric(horizontal: 20),
                                          child: Text(
                                            feature[index],
                                            style: TextStyle(
                                              fontFamily: "Lato",
                                              color: i == index ? Colors.black : Colors.grey,
                                              fontSize: 15,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                        ),
                                        SizedBox(height: 8),
                                        i == index
                                            ? Container(
                                          height: 3,
                                          width: width / 9,
                                          color: Colors.black,
                                        )
                                            : Container(),
                                      ],
                                    ),
                                  );
                                },
                              ),
                            ),
                          ),
                          Expanded(child: Container()),
                        ],
                      ),
                      SizedBox(height: 90),
                      Container(
                        padding: EdgeInsets.only(left: 15),
                        width: width,
                        child: TopAnime(
                          1,
                          20,
                          curve: Curves.fastOutSlowIn,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text("Submit Your,",
                                  style: TextStyle(
                                      fontSize: 40,
                                      fontFamily: "Lato",
                                      color: Colors.black)),
                              Text(
                                "Review",
                                style: TextStyle(
                                  fontSize: 40,
                                  fontFamily: "Lato",
                                  fontWeight: FontWeight.bold,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: height / 99),
                      Column(
                        children: [
                          Container(
                            width: width / 1.2,
                            height: height / 3.10,
                            child: TopAnime(
                              1,
                              15,
                              curve: Curves.easeInExpo,
                              child: TextField(
                                controller: reviewController,
                                cursorColor: Colors.black,
                                style: TextStyle(
                                    color: Colors.black, fontFamily: "Lato"),
                                decoration: InputDecoration(
                                  errorText: errorText.isEmpty ? null : errorText,
                                  fillColor: Colors.grey.withOpacity(0.4),
                                  filled: true,
                                  hintText: "Enter Your Review",
                                  hintStyle: TextStyle(color: Colors.black),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      // The VIEW REPLY button is now changed to a toggle button.
                      // GestureDetector(
                      //   onTap: () {
                      //     setState(() {
                      //       showReply = !showReply;
                      //       print("VIEW REPLY clicked, showReply: $showReply");
                      //     });
                      //   },
                      //   child: Container(
                      //     width: 300,
                      //     padding: EdgeInsets.symmetric(vertical: 10.0),
                      //     decoration: BoxDecoration(
                      //       color: Colors.black,
                      //       borderRadius: BorderRadius.circular(30.0),
                      //     ),
                      //     child: Center(
                      //       child: Text(
                      //         "VIEW REPLY",
                      //         style: TextStyle(
                      //           color: Colors.white,
                      //           fontFamily: "Lato",
                      //           fontWeight: FontWeight.w900,
                      //           fontSize: 20.0,
                      //         ),
                      //       ),
                      //     ),
                      //   ),
                      // ),
                      // Conditionally display the reply view when showReply is true.
                      // if (showReply)
                      //   Padding(
                      //     padding: EdgeInsets.only(top: 20.0),
                      //     child: Container(
                      //       width: width,
                      //       // Adjust the height as needed.
                      //       height: height / 3.0,
                      //       child: UserViewReply(),
                      //     ),
                      //   ),
                    ],
                  ),
                ),
                TopAnime(
                  2,
                  42,
                  curve: Curves.fastOutSlowIn,
                  child: Container(
                    height: height / 6,
                    child: Stack(
                      children: [
                        Padding(
                          padding: EdgeInsets.only(top: 43),
                          child: Container(
                            height: height / 9,
                            color: Colors.grey.withOpacity(0.4),
                          ),
                        ),
                        Positioned(
                          left: 280,
                          top: 10,
                          child: GestureDetector(
                            onTap: () => _sendreview(reviewController.text),
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              width: width / 4,
                              height: height / 12,
                              child: Icon(
                                Icons.arrow_forward,
                                size: 35,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
