import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../animation/animations.dart';
import '../constant.dart';
import '../constant2.dart';

class CChangePasswordScreen extends StatefulWidget {
  @override
  _CChangePasswordScreenState createState() => _CChangePasswordScreenState();
}

class _CChangePasswordScreenState extends State<CChangePasswordScreen> {
  final List<String> feature = ["CHANGE PASSWORD"];
  int i = 0;

  final TextEditingController oldPasswordController = TextEditingController();
  final TextEditingController newPasswordController = TextEditingController();
  final TextEditingController confirmPasswordController = TextEditingController();

  String errorText = "";
  bool isLoading = false;

  Future<void> _changePassword() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? url = prefs.getString("url");
    String? userId = prefs.getString("lid");

    if (url == null || userId == null) {
      setState(() {
        errorText = "Error: Missing credentials. Please log in again.";
      });
      return;
    }

    String oldPassword = oldPasswordController.text.trim();
    String newPassword = newPasswordController.text.trim();
    String confirmPassword = confirmPasswordController.text.trim();

    // ✅ Password Validations (No validation on old password)
    if (!RegExp(r'^\d{6}$').hasMatch(newPassword)) {
      setState(() {
        errorText = "New password must be exactly 6 digits.";
      });
      return;
    }

    if (newPassword == oldPassword) {
      setState(() {
        errorText = "New password cannot be the same as the current password.";
      });
      return;
    }

    if (newPassword != confirmPassword) {
      setState(() {
        errorText = "New passwords do not match.";
      });
      return;
    }

    setState(() => isLoading = true);

    var response = await http.post(
      Uri.parse("$url/candidate_change_password"),
      body: {
        "lid": userId,
        "crnt": oldPassword,
        "newwp": newPassword,
        "confrmp": confirmPassword,
      },
    );

    var jsonResponse = json.decode(response.body);
    setState(() => isLoading = false);

    if (jsonResponse["status"] == "ok") {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Password changed successfully!")),
      );
      Navigator.pop(context);
    } else {
      setState(() {
        errorText = jsonResponse["message"] ?? "Incorrect Current Password.";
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
                      // Header with Back Button
                      Row(
                        children: [
                          IconButton(
                            icon: Icon(Icons.arrow_back, color: Colors.black),
                            onPressed: () => Navigator.pop(context),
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
                                    onTap: () => setState(() => i = index),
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
                              Text("Renew,", style: TextStyle(fontFamily: "Lato", fontSize: 40)),
                              Text("Security", style: TextStyle(fontFamily: "Lato", fontSize: 40, fontWeight: FontWeight.bold)),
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
                            child: TopAnime(
                              1,
                              15,
                              curve: Curves.easeInExpo,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  TextFormField(
                                    controller: oldPasswordController,
                                    obscureText: true,
                                    cursorColor: Colors.black,
                                    style: TextStyle(color: Colors.black, fontFamily: "Lato"),
                                    decoration: kTextFiledInputDecoration.copyWith(labelText: "Current Password"),
                                  ),
                                  SizedBox(height: 20),
                                  TextFormField(
                                    controller: newPasswordController,
                                    obscureText: true,
                                    cursorColor: Colors.black,
                                    keyboardType: TextInputType.number,
                                    style: TextStyle(color: Colors.black, fontFamily: "Lato"),
                                    decoration: kTextFiledInputDecoration.copyWith(labelText: "New Password"),
                                  ),
                                  SizedBox(height: 20),
                                  TextFormField(
                                    controller: confirmPasswordController,
                                    obscureText: true,
                                    cursorColor: Colors.black,
                                    keyboardType: TextInputType.number,
                                    style: TextStyle(color: Colors.black, fontFamily: "Lato"),
                                    decoration: kTextFiledInputDecoration.copyWith(labelText: "Confirm New Password"),
                                  ),
                                  SizedBox(height: 10),
                                  if (errorText.isNotEmpty)
                                    Text(errorText, style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Bottom Section (Change Password Button)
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
                          left: width * 0.7,
                          top: 10,
                          child: GestureDetector(
                            onTap: isLoading ? null : _changePassword,
                            child: Container(
                              decoration: BoxDecoration(
                                color: Colors.black,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              width: width / 4,
                              height: height / 12,
                              child: isLoading
                                  ? Center(child: CircularProgressIndicator(color: Colors.white))
                                  : Icon(Icons.arrow_forward, size: 35, color: Colors.white),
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
