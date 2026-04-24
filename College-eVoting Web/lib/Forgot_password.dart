// // import 'package:flutter/material.dart';
// // import 'dart:convert';
// // import 'package:shared_preferences/shared_preferences.dart';
// // import 'package:http/http.dart' as http;
// //
// // import 'Login.dart';
// // void main() {
// //   runApp(MaterialApp(
// //
// //     home: forgot_password(),
// //   ));
// // }
// //
// // class forgot_password extends StatefulWidget {
// //   @override
// //   forgot_password_State createState() => forgot_password_State();
// // }
// //
// // class forgot_password_State extends State<forgot_password> {
// //   final email = new TextEditingController();
// //   String? errormsg;
// //   bool? error, showprogress;
// //   bool passwordVisible=true;
// //   Future _saveDetails(String email) async {
// //     SharedPreferences p = await SharedPreferences.getInstance();
// //     String? url = p.getString("url");
// //     var data = await http.post(
// //         Uri.parse(url.toString()+"/forgot_password"),
// //         body: {"email":email});
// //
// //     var jsondata = json.decode(data.body);
// // //    if(jsonData["res"])
// //
// //     if(jsondata["status"]=="no"){
// //       setState(() {
// //         // print("kkkkkkkkkkkkk");
// //       });
// //     }
// //     else{
// //       if(jsondata["status"]=="ok"){
// //         setState(() {
// //           // print("lllllllllllllll");
// //         });
// //
// //
// //         Navigator.push(context, MaterialPageRoute(builder: (context)=>login_page()));
// //
// //         //user shared preference to save data
// //       }else{
// //         // print("lllllllllllllllllllllllllllll");
// //       }
// //     }
// //   }
// //
// //
// //
// //
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //
// //         appBar: AppBar(
// //           title: Text('LOGIN PAGE'),
// //
// //
// //         ),
// //
// //         body: Padding(
// //             padding: EdgeInsets.all(15),
// //             child: Column(
// //               children: <Widget>[
// //                 Padding(
// //                   padding: EdgeInsets.all(15),
// //                   child: TextField(
// //
// //                     decoration: InputDecoration(
// //                         border: OutlineInputBorder(),
// //                         labelText: 'Email',
// //                         hintText: 'Enter Your Email',
// //                         prefixIcon: Icon(Icons.email_outlined)
// //                     ),
// //                     controller: email,
// //                   ),
// //                 ),
// //
// //
// //                 Padding(padding: EdgeInsets.all(20),
// //                   child: SizedBox(
// //                     width: 100,
// //                     height: 30,
// //                     child: ElevatedButton(
// //                       // textColor: Colors.white,
// //                       // color: Colors.blue,
// //                       child: Text('send'),
// //                       onPressed: (){
// //                         print("k");
// //                         _saveDetails(email.text);
// //
// //                       },
// //                     ),
// //                   ),
// //                 )
// //               ],
// //             )
// //         )
// //     );
// //   }
// // }
// //
// // class Joke1 {
// //   final String id;
// //   Joke1(this.id);
// // }
//
// // ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables
//
// // ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables
//
// // ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables
//
// import 'dart:convert';
// import 'package:http/http.dart' as http;
// import 'package:flutter/material.dart';
// import 'package:evottingg/animation/animations.dart';
// import 'package:evottingg/screens/signup_screen.dart';
// import 'package:shared_preferences/shared_preferences.dart';
//
// import '../Candidate_home.dart';
// import '../Login.dart';
// import '../Student_home.dart';
// import '../constant.dart';
// import '../constant2.dart';
//
// void main() {
//   runApp(MaterialApp(
//     theme: ThemeData.light(), // Light theme
//     home: ForgotPasswordScreen(),
//   ));
// }
//
// class ForgotPasswordScreen extends StatefulWidget {
//   ForgotPasswordScreen({Key? key}) : super(key: key);
//
//   @override
//   State<ForgotPasswordScreen> createState() => _ForgotPasswordScreenState();
// }
//
// class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
//   final feature = ["FORGOT PASSWORD"];
//
//   int i = 0;
//   final username = TextEditingController();
//   String loginerrorText = "";
//   String loginerror2Text = "";
//
//   Future _saveDetails(String email) async {
//     SharedPreferences p = await SharedPreferences.getInstance();
//     String? url = p.getString("url");
//     var data = await http.post(
//         Uri.parse("$url/forgot_password"),
//         body: {"email": email});
//     var jsondata = json.decode(data.body);
//     if (jsondata["status"] == "no") {
//       setState(() {});
//       Navigator.push(context, MaterialPageRoute(builder: (context) => login_page()));
//     } else {
//       if (jsondata["status"] == "ok") {
//         String uid = jsondata["lid"].toString();
//         SharedPreferences prefs = await SharedPreferences.getInstance();
//         prefs.setString("lid", uid);
//         Navigator.push(context, MaterialPageRoute(builder: (context) => login_page()));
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
//                       Row(
//                         children: [
//                           IconButton(
//                             icon: Icon(Icons.arrow_back, color: Colors.black),
//                             onPressed: () {
//                               Navigator.pop(context);
//                             },
//                           ),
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
//                       Container(
//                         padding: EdgeInsets.only(left: 15),
//                         width: width,
//                         child: TopAnime(
//                           1,
//                           20,
//                           curve: Curves.fastOutSlowIn,
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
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
//                                     controller: username,
//                                     cursorColor: Colors.black,
//                                     style: TextStyle(color: Colors.black, fontFamily: "Lato"),
//                                     showCursor: true,
//                                     decoration: kTextFiledInputDecoration.copyWith(errorText: loginerrorText),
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
//                           padding: EdgeInsets.only(top: 43),
//                           child: Container(height: height / 9, color: Colors.grey.withOpacity(0.4)),
//                         ),
//                         Positioned(
//                           left: 280,
//                           top: 10,
//                           child: GestureDetector(
//                             onTap: () async {
//                               _saveDetails(username.text);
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
import 'package:evottingg/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../animation/animations.dart';
import '../constant.dart';

class ForgotPasswordScreen extends StatefulWidget {
  @override
  _ForgotPasswordScreenState createState() => _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends State<ForgotPasswordScreen> {
  final feature = ["FORGOT PASSWORD"];
  int i = 0;

  final TextEditingController emailController = TextEditingController();
  String errorText = "";

  Future<void> _sendResetEmail() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? url = prefs.getString("url");

    var response = await http.post(
      Uri.parse("$url/forgot_password"),
      body: {"email": emailController.text},
    );

    var jsonResponse = json.decode(response.body);

    if (jsonResponse["status"] == "ok") {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("The password has been sent to your email!")),
      );
      Navigator.push(context, MaterialPageRoute(builder: (context) => LoginScreen()));
    } else {
      setState(() {
        errorText = "Email not found";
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
                      // Back Button & Tab Header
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
                                          padding: EdgeInsets.symmetric(horizontal: 20),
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
                                            ? Container(height: 3, width: width / 5, color: Colors.black)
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

                      // Title Section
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
                              Text("Can't,",
                                  style: TextStyle(
                                    fontFamily: "Lato",
                                    fontSize: 40,
                                  )),
                              Text(
                                "Remember Password",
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

                      // Input Field
                      Column(
                        children: [
                          Container(
                            width: width / 1.2,
                            child: TopAnime(
                              1,
                              15,
                              curve: Curves.easeInExpo,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  TextField(
                                    controller: emailController,
                                    cursorColor: Colors.black,
                                    style: TextStyle(color: Colors.black, fontFamily: "Lato"),
                                    decoration: kTextFiledInputDecoration.copyWith(
                                      labelText: "Enter your email",
                                      errorText: errorText.isNotEmpty ? errorText : null,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 70), // Added space above the spam folder message
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 25),
                        child: Text(
                          "Please check your spam folder if you don't receive the password email within a few minutes.",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.black54,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // Submit Button (Same as Login Page)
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
                          child: Container(height: height / 9, color: Colors.grey.withOpacity(0.4)),
                        ),
                        Positioned(
                          left: 280,
                          top: 10,
                          child: GestureDetector(
                            onTap: _sendResetEmail,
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
