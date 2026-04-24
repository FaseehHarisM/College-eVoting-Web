// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart'as http;
//
// import 'Student_view_post.dart';
// class student_view_election extends StatelessWidget {
//   const student_view_election({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(home: student_view_election_sub(),);
//   }
// }
//
// class student_view_election_sub extends StatefulWidget {
//   const student_view_election_sub({Key? key }) : super(key: key);
//
//   @override
//   State<student_view_election_sub> createState() => _student_view_election_subState();
// }
//
// class _student_view_election_subState extends State<student_view_election_sub> {
//
//   Future<List<Election>> _getJokes() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String b = prefs.getString("lid").toString();
//
//     var data =
//     await http.post(Uri.parse(prefs.getString("url").toString()+"/student_election"),
//
//     );
//
//     var jsonData = json.decode(data.body);
//     List<Election> jokes = [];
//     for (var joke in jsonData["data"]) {
//       print(joke);
//       Election newJoke = Election(
//           joke["id"].toString(),
//           joke["date"],
//           joke["start_date"].toString(),
//           joke["end_date"].toString(),
//           joke["application_start_date"].toString(),
//           joke["application_end_date"].toString(),
//           joke["result_publishing_date"].toString(),
//       );
//       jokes.add(newJoke);
//     }
//     return jokes;
//   }
//
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//        title: Text("view election"),
//       ),
//
//       body: Container(
//
//       child:
//       FutureBuilder(
//         future: _getJokes(),
//         builder: (BuildContext context, AsyncSnapshot snapshot) {
// //              print("snapshot"+snapshot.toString());
//           if (snapshot.data == null) {
//             return Container(
//               child: Center(
//                 child: Text("Loading..."),
//               ),
//             );
//           } else {
//             return ListView.builder(
//               itemCount: snapshot.data.length,
//               itemBuilder: (BuildContext context, int index) {
//                 return Padding(
//                   padding: const EdgeInsets.all(8.0),
//                   child: Card(
//                     elevation: 3,
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(10),
//                       side: BorderSide(color: Colors.grey.shade300),
//                     ),
//                     child: Padding(
//                       padding: const EdgeInsets.all(16.0),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//
//                           SizedBox(height: 10),
//                           _buildRow("date:", snapshot.data[index].date.toString()),
//                           _buildRow("start_date:", snapshot.data[index].start_date.toString()),
//                           _buildRow("end_date:", snapshot.data[index].end_date.toString()),
//                           _buildRow("application_start_date:", snapshot.data[index].application_start_date.toString()),
//                           _buildRow("application_end_date:", snapshot.data[index].application_end_date.toString()),
//                           _buildRow("result_publishing_date:", snapshot.data[index].result_publishing_date.toString()),
//                           Row(children: [
//                              ElevatedButton(
//                               // textColor: Colors.white,
//                               // color: Colors.blue,
//                               child: Text('POST'),
//                               onPressed: () async {
//
//
//                                 SharedPreferences p = await SharedPreferences.getInstance();
//                                 String eid=snapshot.data[index].id.toString();
//                                 p.setString("eid",eid );
//                                 Navigator.push(context, MaterialPageRoute(
//                                     builder: (context)=>student_view_post(
//                                     )));
//                               },
//                             ),
//                           ],)
//
//                         ],
//                       ),
//                     ),
//                   ),
//                 );
//               },
//             );
//
//
//           }
//         },
//
//
//       ),
//
//
//
//
//
//     ),);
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
// class Election {
//   final String id;
//   final String date;
//   final String start_date;
//   final String end_date;
//   final String application_start_date;
//   final String application_end_date;
//   final String result_publishing_date;
//
//
//
//
//   Election(this.id,this.date, this.start_date,this.end_date,this.application_start_date,this.application_end_date,this.result_publishing_date);
// //  print("hiiiii");
// }
//

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

import 'Student_view_post.dart';

class StudentViewElection extends StatelessWidget {
  const StudentViewElection({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: StudentViewElectionSub(),
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white, // White background
        primaryColor: Colors.black,
      ),
    );
  }
}

class StudentViewElectionSub extends StatefulWidget {
  const StudentViewElectionSub({Key? key}) : super(key: key);

  @override
  State<StudentViewElectionSub> createState() => _StudentViewElectionSubState();
}

class _StudentViewElectionSubState extends State<StudentViewElectionSub> {
  Future<List<Election>> _fetchElections() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var url = prefs.getString("url").toString() + "/student_election";

    var response = await http.post(Uri.parse(url));
    var jsonData = json.decode(response.body);

    List<Election> elections = [];
    for (var item in jsonData["data"]) {
      Election election = Election(
        item["id"].toString(),
        item["nomination_start_date"].toString(),
        item["nomination_end_date"].toString(),
        item["election_date"],
        item["start_time"].toString(),
        item["end_time"].toString(),
        item["result_publishing_date"].toString(),
        item["result_publishing_time"].toString(),
      );
      elections.add(election);
    }
    return elections;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFCFAF8),
      // appBar: AppBar(
      //   title: Text("View Elections", style: TextStyle(color: Colors.black)),
      //   backgroundColor: Colors.white,
      //   iconTheme: IconThemeData(color: Colors.black),
      //   elevation: 2,
      // ),
      body: FutureBuilder(
        future: _fetchElections(),
        builder: (BuildContext context, AsyncSnapshot snapshot) {
          if (snapshot.data == null) {
            return Center(child: CircularProgressIndicator(color: Colors.black));
          } else {
            return ListView.builder(
              padding: EdgeInsets.all(10),
              itemCount: snapshot.data.length,
              itemBuilder: (BuildContext context, int index) {
                return ElectionCard(snapshot.data[index]);
              },
            );
          }
        },
      ),
    );
  }
}

class ElectionCard extends StatelessWidget {
  final Election election;
  ElectionCard(this.election);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 15),
      padding: EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.grey[200], // Light grey background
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
              "Election Date: ${election.election_date}",
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: 10),
          _buildDetailRow("Nomination Start Date", election.nomination_start_date),
          _buildDetailRow("Nomination End Date", election.nomination_end_date),
          _buildDetailRow("Start Time", election.start_time),
          _buildDetailRow("End Time", election.end_time),
          _buildDetailRow("Result Publishing Date", election.result_publishing_date),
          _buildDetailRow("Result Publishing Time", election.result_publishing_time),
          SizedBox(height: 10),
          Center(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black, // Black button
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
              ),
              child: Text(
                "VIEW POSTS",
                style: TextStyle(color: Colors.white),
              ),
              onPressed: () async {
                SharedPreferences prefs = await SharedPreferences.getInstance();
                prefs.setString("eid", election.id);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => student_view_post()),
                );
              },
            ),
          ),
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

class Election {
  final String id;
  final String nomination_start_date;
  final String nomination_end_date;
  final String election_date;
  final String start_time;
  final String end_time;
  final String result_publishing_date;
  final String result_publishing_time;

  Election(
      this.id,
      this.nomination_start_date,
      this.nomination_end_date,
      this.election_date,
      this.start_time,
      this.end_time,
      this.result_publishing_date,
      this.result_publishing_time,
      );
}
