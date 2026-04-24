
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class student_view_result2 extends StatelessWidget {
  const student_view_result2({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: student_view_result2Sub(),
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white, // White background
        primaryColor: Colors.black,
      ),
    );
  }
}

class student_view_result2Sub extends StatefulWidget {
  const student_view_result2Sub({Key? key}) : super(key: key);

  @override
  State<student_view_result2Sub> createState() => _student_view_result2SubState();
}

class _student_view_result2SubState extends State<student_view_result2Sub> {
  Future<List<ViewResult>> _fetchResults() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var url = prefs.getString("url").toString() + "/student_view_result";

    var response = await http.post(Uri.parse(url));
    var jsonData = json.decode(response.body);

    List<ViewResult> results = [];
    for (var item in jsonData["data"]) {
      ViewResult result = ViewResult(
        item["id"].toString(),
        item["date"],
        item["post_name"].toString(),
        item["name"].toString(),
        item["sem"].toString(),
        item["course_name"].toString(),
        item["lead"].toString(),
      );
      results.add(result);
    }
    return results;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: Text("Election Results", style: TextStyle(color: Colors.black)),
      //   backgroundColor: Colors.white,
      //   iconTheme: IconThemeData(color: Colors.black),
      //   elevation: 2,
      // ),
      body: FutureBuilder(
        future: _fetchResults(),
        builder: (BuildContext context, AsyncSnapshot snapshot) {
          if (snapshot.data == null) {
            return Center(child: CircularProgressIndicator(color: Colors.black));
          } else {
            return ListView.builder(
              padding: EdgeInsets.all(10),
              itemCount: snapshot.data.length,
              itemBuilder: (BuildContext context, int index) {
                return ResultCard(snapshot.data[index]);
              },
            );
          }
        },
      ),
    );
  }
}

class ResultCard extends StatelessWidget {
  final ViewResult result;
  ResultCard(this.result);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 15),
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.grey[200], // Light grey background for the box
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[400]!), // Grey border
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              "Election Date: ${result.date}",
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: 10),
          _buildDetailRow("Post Name", result.post_name),
          _buildDetailRow("Candidate", result.name),
          _buildDetailRow("Semester", result.sem),
          _buildDetailRow("Course", result.course_name),
          _buildDetailRow("Lead", result.lead, highlight: true),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value, {bool highlight = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Text(
              "$label:",
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: Colors.grey[700],
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              value,
              style: TextStyle(
                fontSize: 14,
                color: highlight ? Colors.black : Colors.black87,
                fontWeight: highlight ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ViewResult {
  final String id;
  final String date;
  final String post_name;
  final String name;
  final String sem;
  final String course_name;
  final String lead;

  ViewResult(this.id, this.date, this.post_name, this.name, this.sem, this.course_name, this.lead);
}
