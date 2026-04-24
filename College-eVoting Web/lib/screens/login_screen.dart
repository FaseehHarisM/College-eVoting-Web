// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:flutter/material.dart';
// import 'package:evottingg/animation/animations.dart';
// import 'package:evottingg/screens/signup_screen.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import '../Candidate_home.dart';
// import '../Forgot_password.dart';
// import '../Student_home.dart';
// import '../cmain1.dart';
// import '../constant.dart';
// import '../constant2.dart';
// import '../main2.dart';
//
// void main() {
//   runApp(MaterialApp(
//     debugShowCheckedModeBanner: false,
//     theme: ThemeData.light(), // Light theme
//     home: LoginScreen(),
//   ));
// }
//
// // class ForgotPasswordScreen extends StatelessWidget {
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       appBar: AppBar(title: Text('Forgot Password')),
// //       body: Center(child: Text('Forgot Password Screen')),
// //     );
// //   }
// // }
//
// class LoginScreen extends StatefulWidget {
//   LoginScreen({Key? key}) : super(key: key);
//
//   @override
//   State<LoginScreen> createState() => _LoginScreenState();
// }
//
// class _LoginScreenState extends State<LoginScreen> {
//   final feature = ["LOGIN"];
//
//   int i = 0;
//   final username = TextEditingController();
//   final password = TextEditingController();
//   String loginerrorText = "";
//   String loginerror2Text = "";
//
//   Future _saveDetails(String uname, String passw) async {
//     SharedPreferences p = await SharedPreferences.getInstance();
//     String? url = p.getString("url");
//     var data = await http.post(
//         Uri.parse("$url/and_login"),
//         body: {"uname": uname, "password": passw});
//     var jsondata = json.decode(data.body);
//     if (jsondata["status"] == "no") {
//       setState(() {});
//       Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen()));
//     } else {
//       if (jsondata["status"] == "ok") {
//         if (jsondata['type'] == "student") {
//           String uid = jsondata["lid"].toString();
//           SharedPreferences prefs = await SharedPreferences.getInstance();
//           prefs.setString("lid", uid);
//           Navigator.push(context, MaterialPageRoute(builder: (context) => MyApp_Stud()));
//         } else {
//           String uid = jsondata["lid"].toString();
//           SharedPreferences prefs = await SharedPreferences.getInstance();
//           prefs.setString("lid", uid);
//           Navigator.push(context, MaterialPageRoute(builder: (context) => MyApp_Cand()));
//         }
//       }
//     }
//   }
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
//                       // Tab Bar
//                       Row(
//                         children: [
//                           Container(
//                             height: height / 19,
//                             width: width / 2,
//                             child: TopAnime(
//                               2,
//                               5,
//                               child: ListView.builder(
//                                 itemCount: feature.length,
//                                 scrollDirection: Axis.horizontal,
//                                 itemBuilder: (BuildContext context, int index) {
//                                   return GestureDetector(
//                                     onTap: () {
//                                       setState(() {
//                                         i = index;
//                                       });
//                                     },
//                                     child: Column(
//                                       children: [
//                                         Padding(
//                                           padding: EdgeInsets.symmetric(horizontal: 20),
//                                           child: Text(
//                                             feature[index],
//                                             style: TextStyle(
//                                               fontFamily: "Lato",
//                                               color: i == index
//                                                   ? Colors.black
//                                                   : Colors.grey,
//                                               fontSize: 15,
//                                               fontWeight: FontWeight.bold,
//                                             ),
//                                           ),
//                                         ),
//                                         SizedBox(height: 8),
//                                         i == index
//                                             ? Container(height: 3, width: width / 9, color: Colors.black)
//                                             : Container(),
//                                       ],
//                                     ),
//                                   );
//                                 },
//                               ),
//                             ),
//                           ),
//                           Expanded(child: Container()),
//                         ],
//                       ),
//                       SizedBox(height: 50),
//                       // Welcome Text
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
//                               Text("Welcome to,",
//                                   style: TextStyle(
//                                     fontFamily: "Lato",
//                                     fontSize: 40,
//                                   )),
//                               Text(
//                                 "Login Page",
//                                 style: TextStyle(
//                                   fontFamily: "Lato",
//                                   fontSize: 40,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//                       SizedBox(height: height / 14),
//                       // Input Fields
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
//                                     controller: username,
//                                     cursorColor: Colors.black,
//                                     style: TextStyle(color: Colors.black, fontFamily: "Lato"),
//                                     showCursor: true,
//                                     decoration: kTextFiledInputDecoration.copyWith(errorText: loginerrorText),
//                                   ),
//                                   SizedBox(height: 25),
//                                   TextField(
//                                     controller: password,
//                                     cursorColor: Colors.black,
//                                     style: TextStyle(color: Colors.black, fontFamily: "Lato"),
//                                     decoration: kTextFiledInputDecoration2.copyWith(errorText: loginerror2Text),
//                                   ),
//                                   SizedBox(height: 5),
//                                 ],
//                               ),
//                             ),
//                           ),
//                         ],
//                       ),
//                       // Forgot Password Link
//                       GestureDetector(
//                         onTap: () {
//                           // Navigate to Forgot Password Screen
//                           Navigator.push(
//                             context,
//                             MaterialPageRoute(builder: (context) => ForgotPasswordScreen()),
//                           );
//                         },
//                         child: Text(
//                           "Forgot Password?",
//                           style: TextStyle(
//                             color: Colors.black,
//                             fontFamily: "Lato",
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 // Bottom Section
//                 TopAnime(
//                   2,
//                   42,
//                   curve: Curves.fastOutSlowIn,
//                   child: Container(
//                     height: height / 6,
//                     child: Stack(
//                       children: [
//                         Padding(
//                           padding: EdgeInsets.only(top: 43),
//                           child: Container(height: height / 9, color: Colors.grey.withOpacity(0.4)),
//                         ),
//                         Positioned(
//                           left: 280,
//                           top: 10,
//                           child: GestureDetector(
//                             onTap: () async {
//                               _saveDetails(username.text, password.text);
//                               // Login Functionality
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
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';
import 'package:evottingg/animation/animations.dart';
import 'package:evottingg/screens/signup_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../Candidate_home.dart';
import '../Forgot_password.dart';
import '../Student_home.dart';
import '../cmain1.dart';
import '../constant.dart';
import '../constant2.dart';
import '../main2.dart';

void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData.light(), // Light theme
    home: LoginScreen(),
  ));
}

class LoginScreen extends StatefulWidget {
  LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final feature = ["LOGIN"];
  int i = 0;
  final username = TextEditingController();
  final password = TextEditingController();
  String loginerrorText = "";
  String loginerror2Text = "";

  // Email validation function using regex.
  bool _isValidEmail(String email) {
    final RegExp emailRegex = RegExp(
        r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
    return emailRegex.hasMatch(email);
  }

  // Modified _saveDetails returns a status string.
  Future<String> _saveDetails(String uname, String passw) async {
    SharedPreferences p = await SharedPreferences.getInstance();
    String? url = p.getString("url");
    var data = await http.post(Uri.parse("$url/and_login"),
        body: {"uname": uname, "password": passw});
    var jsondata = json.decode(data.body);

    if (jsondata["status"] == "no") {
      return "wrong_credentials";
    } else if (jsondata["status"] == "ok") {
      SharedPreferences prefs = await SharedPreferences.getInstance();
      String uid = jsondata["lid"].toString();
      prefs.setString("lid", uid);
      if (jsondata['type'] == "student") {
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => MyApp_Stud()));
      } else {
        Navigator.push(context,
            MaterialPageRoute(builder: (context) => MyApp_Cand()));
      }
      return "success";
    }
    return "error";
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
                      // Tab Bar
                      Row(
                        children: [
                          Container(
                            height: height / 19,
                            width: width / 2,
                            child: TopAnime(
                              2,
                              5,
                              child: ListView.builder(
                                itemCount: feature.length,
                                scrollDirection: Axis.horizontal,
                                itemBuilder: (BuildContext context, int index) {
                                  return GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        i = index;
                                      });
                                    },
                                    child: Column(
                                      children: [
                                        Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 20),
                                          child: Text(
                                            feature[index],
                                            style: TextStyle(
                                              fontFamily: "Lato",
                                              color: i == index
                                                  ? Colors.black
                                                  : Colors.grey,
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
                                            color: Colors.black)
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
                      SizedBox(height: 50),
                      // Welcome Text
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
                              Text("Welcome to,",
                                  style: TextStyle(
                                    fontFamily: "Lato",
                                    fontSize: 40,
                                  )),
                              Text(
                                "Login Page",
                                style: TextStyle(
                                  fontFamily: "Lato",
                                  fontSize: 40,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: height / 14),
                      // Input Fields
                      Column(
                        children: [
                          Container(
                            width: width / 1.2,
                            height: height / 3.10,
                            child: TopAnime(
                              1,
                              15,
                              curve: Curves.easeInExpo,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  TextField(
                                    controller: username,
                                    cursorColor: Colors.black,
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontFamily: "Lato"),
                                    showCursor: true,
                                    decoration: kTextFiledInputDecoration
                                        .copyWith(errorText: loginerrorText),
                                  ),
                                  SizedBox(height: 25),
                                  TextField(
                                    controller: password,
                                    cursorColor: Colors.black,
                                    style: TextStyle(
                                        color: Colors.black,
                                        fontFamily: "Lato"),
                                    obscureText: true,
                                    decoration: kTextFiledInputDecoration2
                                        .copyWith(errorText: loginerror2Text),
                                  ),
                                  SizedBox(height: 5),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      // Forgot Password Link
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) => ForgotPasswordScreen()),
                          );
                        },
                        child: Text(
                          "Forgot Password?",
                          style: TextStyle(
                            color: Colors.black,
                            fontFamily: "Lato",
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // Bottom Section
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
                              color: Colors.grey.withOpacity(0.4)),
                        ),
                        Positioned(
                          left: 280,
                          top: 10,
                          child: GestureDetector(
                            onTap: () async {
                              // Validate input fields.
                              setState(() {
                                if (username.text.isEmpty) {
                                  loginerrorText = "Enter a valid email";
                                } else if (!_isValidEmail(username.text)) {
                                  loginerrorText =
                                  "Enter a correct email format";
                                } else {
                                  loginerrorText = "";
                                }
                                loginerror2Text = password.text.isEmpty
                                    ? "Enter a valid password"
                                    : "";
                              });

                              // If no validation errors, try login.
                              if (loginerrorText.isEmpty &&
                                  loginerror2Text.isEmpty) {
                                String response = await _saveDetails(
                                    username.text, password.text);
                                if (response == "wrong_credentials") {
                                  setState(() {
                                    loginerrorText = "Wrong email or password";
                                    loginerror2Text = "Wrong email or password";
                                  });
                                }
                              }
                            },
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
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
