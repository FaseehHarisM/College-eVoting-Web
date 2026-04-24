// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart'as http;
//
// class student_view_candidates extends StatelessWidget {
//   const student_view_candidates({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(home: student_view_candidates_sub(),);
//   }
// }
//
//
// class student_view_candidates_sub extends StatefulWidget {
//   const student_view_candidates_sub({Key? key}) : super(key: key);
//
//   @override
//   State<student_view_candidates_sub> createState() => _student_view_candidates_subState();
// }
//
// class _student_view_candidates_subState extends State<student_view_candidates_sub> {
//
//   Future<List<view_candidates>> _getJokes() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String b = prefs.getString("lid").toString();
//
//     var data =
//     await http.post(Uri.parse(prefs.getString("url").toString()+"/student_view_candidates"),
//
//     );
//
//     var jsonData = json.decode(data.body);
//     List<view_candidates> jokes = [];
//     for (var joke in jsonData["data"]) {
//       print(joke);
//       view_candidates newJoke = view_candidates(
//         joke["id"].toString(),
//         joke["status"],
//         joke["applying_date"].toString(),
//         joke["reason"].toString(),
//         joke["post_name"].toString(),
//         joke["details"].toString(),
//         joke["name"].toString(),
//         joke["phone"].toString(),
//         joke["sem"].toString(),
//         joke["email"].toString(),
//         joke["course_name"].toString(),
//       );
//       jokes.add(newJoke);
//     }
//     return jokes;
//   }
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("view candidates"),
//       ),
//
//
//       body: Container(
//
//         child:
//         FutureBuilder(
//           future: _getJokes(),
//           builder: (BuildContext context, AsyncSnapshot snapshot) {
// //              print("snapshot"+snapshot.toString());
//             if (snapshot.data == null) {
//               return Container(
//                 child: Center(
//                   child: Text("Loading..."),
//                 ),
//               );
//             } else {
//               return ListView.builder(
//                 itemCount: snapshot.data.length,
//                 itemBuilder: (BuildContext context, int index) {
//                   return Padding(
//                     padding: const EdgeInsets.all(8.0),
//                     child: Card(
//                       elevation: 3,
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(10),
//                         side: BorderSide(color: Colors.grey.shade300),
//                       ),
//                       child: Padding(
//                         padding: const EdgeInsets.all(16.0),
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//
//                             SizedBox(height: 10),
//                             _buildRow("status:", snapshot.data[index].status.toString()),
//                             _buildRow("applying_date:", snapshot.data[index].applying_date.toString()),
//                             _buildRow("reason:", snapshot.data[index].reason.toString()),
//                             _buildRow("post_name:", snapshot.data[index].post_name.toString()),
//                             _buildRow("details:", snapshot.data[index].details.toString()),
//                             _buildRow("name:", snapshot.data[index].name.toString()),
//                             _buildRow("phone:", snapshot.data[index].phone.toString()),
//                             _buildRow("sem:", snapshot.data[index].sem.toString()),
//                             _buildRow("email:", snapshot.data[index].email.toString()),
//                             _buildRow("course_name:", snapshot.data[index].course_name.toString()),
//                         ],
//                         ),
//                       ),
//                     ),
//                   );
//                 },
//               );
//
//
//             }
//           },
//
//
//         ),
//
//
//
//
//
//       ),);
//   }
//
//   Widget _buildRow(String label, String value) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 4),
//       child: Row(
//         children: [
//           SizedBox(
//             width: 100,
//             child: Text(
//               label,
//               style: TextStyle(
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ),
//           SizedBox(width: 5),
//           Flexible(
//             child: Text(
//               value,
//               style: TextStyle(
//                 color: Colors.grey.shade800,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class view_candidates {
//   final String id;
//   final String status;
//   final String applying_date;
//   final String reason;
//   final String post_name;
//   final String details;
//   final String name;
//   final String phone;
//   final String sem;
//   final String email;
//   final String course_name;
//
//
//
//   view_candidates(this.id,this.status, this.applying_date,this.reason,this.post_name,this.details,this.name,this.phone,this.sem,this.email,this.course_name);
// //  print("hiiiii");
// }
//
//

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class StudentViewCandidates extends StatelessWidget {
  const StudentViewCandidates({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: StudentViewCandidatesSub(),
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white, // White background
        primaryColor: Colors.black,
      ),
    );
  }
}

class StudentViewCandidatesSub extends StatefulWidget {
  const StudentViewCandidatesSub({Key? key}) : super(key: key);

  @override
  State<StudentViewCandidatesSub> createState() => _StudentViewCandidatesSubState();
}

class _StudentViewCandidatesSubState extends State<StudentViewCandidatesSub> {
  Future<List<Candidate>> _fetchCandidates() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String url = prefs.getString("url").toString();

    var response = await http.post(Uri.parse(url + "/student_view_candidates"));
    var jsonData = json.decode(response.body);

    List<Candidate> candidates = [];
    for (var item in jsonData["data"]) {
      candidates.add(Candidate(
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
      //   title: Text("View Candidates", style: TextStyle(color: Colors.black)),
      //   backgroundColor: Colors.white,
      //   iconTheme: IconThemeData(color: Colors.black),
      //   elevation: 2,
      // ),
      body: FutureBuilder(
        future: _fetchCandidates(),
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
  final Candidate candidate;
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

class Candidate {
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

  Candidate(this.id, this.status, this.applyingDate, this.reason, this.postName, this.details, this.name, this.phone, this.sem, this.email, this.courseName);
}
