import 'package:evottingg/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

import 'Login.dart';
void main() {
  runApp(MaterialApp(
    debugShowCheckedModeBanner: false,

    home: ip_page(),
  ));
}

class ip_page extends StatefulWidget {
  @override
  ip_page_State createState() => ip_page_State();
}

class ip_page_State extends State<ip_page> {
  final txtFullName = new TextEditingController();
  String? errormsg;
  bool? error, showprogress;
  bool passwordVisible=true;
  @override
  Widget build(BuildContext context) {
    return Scaffold(

        appBar: AppBar(
          title: Text('IP PAGE'),


        ),

        body: Padding(
            padding: EdgeInsets.all(15),
            child: Column(
              children: <Widget>[
                Padding(
                  padding: EdgeInsets.all(15),
                  child: TextField(

                    decoration: InputDecoration(
                        border: OutlineInputBorder(),
                        labelText: 'Ip Address',
                        hintText: 'Enter Your Ip Address',
                        prefixIcon: Icon(Icons.email_outlined)
                    ),
                    controller: txtFullName,
                  ),
                ),

                Padding(padding: EdgeInsets.all(20),
                  child: SizedBox(
                    width: 100,
                    height: 30,
                    child: ElevatedButton(
                      // textColor: Colors.white,
                      // color: Colors.blue,
                      child: Text('Save'),
                      onPressed: () async {


                        SharedPreferences p = await SharedPreferences.getInstance();
                        p.setString("ip", txtFullName.text);
                        p.setString("url", "http://${txtFullName.text}:1234");
                        Navigator.push(context, MaterialPageRoute(
                            builder: (context)=>LoginScreen(
                            )));
                      },
                    ),
                  ),
                )
              ],
            )
        )
    );
  }
}

class Joke1 {
  final String id;
  Joke1(this.id);
}
