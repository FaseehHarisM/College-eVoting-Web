import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class CandidateViewOtherCandidates extends StatelessWidget {
  const CandidateViewOtherCandidates({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CandidateViewOtherCandidatesSub(),
    );
  }
}

class CandidateViewOtherCandidatesSub extends StatefulWidget {
  const CandidateViewOtherCandidatesSub({Key? key}) : super(key: key);

  @override
  State<CandidateViewOtherCandidatesSub> createState() => _CandidateViewOtherCandidatesSubState();
}

class _CandidateViewOtherCandidatesSubState extends State<CandidateViewOtherCandidatesSub> {
  Future<List<ViewOtherCandidates>> _fetchOtherCandidates() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String url = prefs.getString("url").toString();

    var response = await http.post(Uri.parse(url + "/candidate_view_other_candidates"));
    var jsonData = json.decode(response.body);

    List<ViewOtherCandidates> candidates = [];
    for (var item in jsonData["data"]) {
      candidates.add(ViewOtherCandidates(
        item["id"].toString(),
        item["status"],
        item["applying_date"].toString(),
        item["reason"].toString(),
        item["post_name"].toString(),
        item["details"].toString(),
        item["name"].toString(),
        item["phone"].toString(),
        item["sem"].toString(),
        item["email"].toString(),
        item["course_name"].toString(),
      ));
    }
    return candidates;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFCFAF8),
      // appBar: AppBar(
      //   title: Text("View Other Candidates", style: TextStyle(color: Colors.black)),
      //   backgroundColor: Colors.white,
      //   iconTheme: IconThemeData(color: Colors.black),
      //   elevation: 2,
      // ),
      body: FutureBuilder(
        future: _fetchOtherCandidates(),
        builder: (BuildContext context, AsyncSnapshot snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator(color: Colors.black));
          } else if (!snapshot.hasData || snapshot.data.isEmpty) {
            return Center(child: Text("No candidates available.", style: TextStyle(color: Colors.black54)));
          } else {
            return ListView.builder(
              padding: EdgeInsets.all(10),
              itemCount: snapshot.data.length,
              itemBuilder: (BuildContext context, int index) {
                return CandidateCard(snapshot.data[index]);
              },
            );
          }
        },
      ),
    );
  }
}

class CandidateCard extends StatelessWidget {
  final ViewOtherCandidates candidate;
  CandidateCard(this.candidate);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 15),
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[400]!),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildDetailRow("Status", candidate.status),
          _buildDetailRow("Applying Date", candidate.applyingDate),
          _buildDetailRow("Reason", candidate.reason),
          _buildDetailRow("Post Name", candidate.postName),
          _buildDetailRow("Details", candidate.details),
          _buildDetailRow("Name", candidate.name),
          _buildDetailRow("Phone", candidate.phone),
          _buildDetailRow("Semester", candidate.sem),
          _buildDetailRow("Email", candidate.email),
          _buildDetailRow("Course", candidate.courseName),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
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
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ViewOtherCandidates {
  final String id;
  final String status;
  final String applyingDate;
  final String reason;
  final String postName;
  final String details;
  final String name;
  final String phone;
  final String sem;
  final String email;
  final String courseName;

  ViewOtherCandidates(this.id, this.status, this.applyingDate, this.reason, this.postName, this.details, this.name, this.phone, this.sem, this.email, this.courseName);
}
