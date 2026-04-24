// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:evottingg/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:evottingg/animation/animations.dart';
import 'package:evottingg/screens/signup_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../ipconstant.dart';
import 'package:flutter/services.dart';

void main(){
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,
    theme: ThemeData.light(), // Light theme
    home: IpScreen(),
  ));
}

class IpScreen extends StatefulWidget {
  IpScreen({Key? key}) : super(key: key);

  @override
  State<IpScreen> createState() => _IpScreenState();
}

class _IpScreenState extends State<IpScreen> {
  final feature = ["IP PAGE" ];

  int i = 0;
  final username = TextEditingController();
  final password = TextEditingController();
  String iperror_text = "";

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return SafeArea(
      child: GestureDetector(
        onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
        child: Scaffold(
            backgroundColor: Colors.white,
            body: i == 0
                ? SingleChildScrollView(
              child: Column(
                children: [
                  Container(
                    margin: EdgeInsets.all(25),
                    child: Column(
                      children: [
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
                                    itemBuilder:
                                        (BuildContext context, int index) {
                                      return GestureDetector(
                                        onTap: () {
                                          setState(() {
                                            i = index;
                                          });
                                        },
                                        child: Column(
                                          children: [
                                            Padding(
                                              padding:
                                              const EdgeInsets.symmetric(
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
                                            SizedBox(
                                              height: 8,
                                            ),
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
                            ]),
                        SizedBox(
                          height: 50,
                        ),
                        Container(
                          padding: EdgeInsets.only(left: 15),
                          width: width,
                          child: TopAnime(
                            1,
                            20,
                            curve: Curves.fastOutSlowIn,
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                Text("Welcome to,",
                                    style: TextStyle(
                                      fontSize: 40,
                                      fontFamily: "Lato", // Use the defined font family
                                      color: Colors.black,
                                    )),
                                Text(
                                  "IP Page",
                                  style: TextStyle(
                                    fontSize: 40,
                                    fontFamily: "Lato", // Use the defined font family
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(
                          height: height / 14,
                        ),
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
                                  crossAxisAlignment:
                                  CrossAxisAlignment.start,
                                  children: [
                                    TextField(
                                      controller: username,
                                      cursorColor: Colors.black,
                                      style:
                                      TextStyle(color: Colors.black, fontFamily: "Lato"),
                                      showCursor: true,
                                      decoration:
                                      kTextFiledInputDecoration.copyWith(
                                          errorText: iperror_text,
                                          fillColor: Colors.grey.withOpacity(0.4),
                                          filled: true,
                                          hintStyle: TextStyle(color: Colors.white),
                                          border: OutlineInputBorder(
                                            borderRadius: BorderRadius.circular(10),
                                          )
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                  i == 0
                      ? TopAnime(
                    2,
                    42,
                    curve: Curves.fastOutSlowIn,
                    child: Container(
                      height: height / 6,
                      child: Stack(
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 43),
                            child: Container(
                                height: height / 9,
                                color:
                                Colors.grey.withOpacity(0.4)),
                          ),
                          Positioned(
                            left: 280,
                            top: 10,
                            child: GestureDetector(
                              onTap: () async {
                                if(username.text.isEmpty){
                                  setState(() {
                                    iperror_text = "Please Enter a Valid IP Address";
                                  });
                                } else {
                                  SharedPreferences p = await SharedPreferences.getInstance();
                                  p.setString("ip", username.text);
                                  p.setString("url", "http://${username.text}:1234");
                                  Navigator.push(context, MaterialPageRoute(
                                      builder: (context)=>LoginScreen()));
                                }
                              },
                              child: Container(
                                decoration: BoxDecoration(
                                    color: Colors.black,
                                    borderRadius:
                                    BorderRadius.circular(20)),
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
                      : SignUPScreen()
                ],
              ),
            )
                : SignUPScreen()),
      ),
    );
  }
}


