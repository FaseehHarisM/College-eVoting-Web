import 'package:flutter/material.dart';

// Repeated code for TextField
const kTextFiledInputDecoration = InputDecoration(

  focusedBorder: UnderlineInputBorder(
    borderSide: BorderSide(color: Colors.black),
  ),
  enabledBorder: UnderlineInputBorder(
    borderSide: BorderSide(color: Colors.grey, width: 2),
  ),
  labelText: " IP Address",
  labelStyle:
  TextStyle(color: Colors.black38,fontFamily: "Lato", fontSize: 14, fontWeight: FontWeight.w400),
);
