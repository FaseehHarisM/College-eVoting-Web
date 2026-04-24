import 'package:evottingg/Candidate_home.dart';
import 'package:evottingg/Student_home.dart';
import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'Forgot_password.dart';
import 'package:evottingg/animation/animations.dart';

void main() {
  runApp(MaterialApp(
    home: login_page(),
  ));
}

class login_page extends StatefulWidget {
  @override
  LoginPageState createState() => LoginPageState();
}

class LoginPageState extends State<login_page> {
  final username = TextEditingController(text: "student");
  final password = TextEditingController();
  String? errormsg;
  bool? error, showprogress;
  bool passwordVisible = true;

  Future _saveDetails(String uname, String passw) async {
    SharedPreferences p = await SharedPreferences.getInstance();
    String? url = p.getString("url");
    var data = await http.post(
        Uri.parse("$url/and_login"),
        body: {"uname": uname, "password": passw});
    var jsondata = json.decode(data.body);
    if (jsondata["status"] == "no") {
      setState(() {});
      Navigator.push(context, MaterialPageRoute(builder: (context) => login_page()));
    } else {
      if (jsondata["status"] == "ok") {
        print(jsondata['type']);
        if (jsondata['type'] == "student") {
          String uid = jsondata["lid"].toString();
          SharedPreferences prefs = await SharedPreferences.getInstance();
          prefs.setString("lid", uid);
          Navigator.push(context, MaterialPageRoute(builder: (context) => student_home()));
        } else {
          String uid = jsondata["lid"].toString();
          SharedPreferences prefs = await SharedPreferences.getInstance();
          prefs.setString("lid", uid);
          Navigator.push(context, MaterialPageRoute(builder: (context) => candidate_home()));
        }
      }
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
          backgroundColor: Color(0xfffdfdfd),
          body: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  margin: EdgeInsets.all(25),
                  child: Column(
                    children: [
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
                              Text("Welcome Back,", style: TextStyle(fontSize: 40, fontWeight: FontWeight.w300)),
                              Text("Login Page", style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold)),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: height / 14),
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
                                    style: TextStyle(color: Colors.black),
                                    decoration: InputDecoration(
                                      fillColor: Colors.grey.withOpacity(0.4),
                                      filled: true,
                                      border: OutlineInputBorder(),
                                      labelText: 'Username',
                                      hintText: 'Enter Your Username',
                                      prefixIcon: Icon(Icons.email_outlined),
                                    ),
                                  ),
                                  SizedBox(height: 25),
                                  TextField(
                                    controller: password,
                                    cursorColor: Colors.black,
                                    obscureText: passwordVisible,
                                    style: TextStyle(color: Colors.black),
                                    decoration: InputDecoration(
                                      fillColor: Colors.grey.withOpacity(0.4),
                                      filled: true,
                                      border: OutlineInputBorder(),
                                      labelText: 'Password',
                                      hintText: 'Enter Your Password',
                                      prefixIcon: Icon(Icons.lock_outline),
                                      suffixIcon: IconButton(
                                        icon: Icon(passwordVisible ? Icons.visibility : Icons.visibility_off),
                                        onPressed: () {
                                          setState(() {
                                            passwordVisible = !passwordVisible;
                                          });
                                        },
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      GestureDetector(
                        onTap: () {
                          _saveDetails(username.text, password.text);
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: Color(0xFF757575),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          width: width / 4,
                          height: height / 12,
                          child: Icon(Icons.arrow_forward, size: 35, color: Colors.white),
                        ),
                      ),
                    ],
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
