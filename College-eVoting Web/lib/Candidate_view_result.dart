// // import 'dart:convert';
// //
// // import 'package:flutter/material.dart';
// // import 'package:shared_preferences/shared_preferences.dart';
// // import 'package:http/http.dart'as http;
// //
// // class candidate_view_result extends StatelessWidget {
// //   const candidate_view_result({Key? key}) : super(key: key);
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return MaterialApp(
// //       home: candidate_view_result_sub(),
// //     );
// //   }
// // }
// //
// // class candidate_view_result_sub extends StatefulWidget {
// //   const candidate_view_result_sub({Key? key}) : super(key: key);
// //
// //   @override
// //   State<candidate_view_result_sub> createState() => _candidate_view_result_subState();
// // }
// //
// // class _candidate_view_result_subState extends State<candidate_view_result_sub> {
// //
// //
// //   Future<List<view_result>> _getJokes() async {
// //     SharedPreferences prefs = await SharedPreferences.getInstance();
// //     String b = prefs.getString("lid").toString();
// //
// //     var data =
// //     await http.post(Uri.parse(prefs.getString("url").toString()+"/student_view_result"),
// //
// //     );
// //
// //     var jsonData = json.decode(data.body);
// //     List<view_result> jokes = [];
// //     for (var joke in jsonData["data"]) {
// //       print(joke);
// //       view_result newJoke = view_result(
// //         joke["id"].toString(),
// //         joke["date"],
// //         joke["post_name"].toString(),
// //         joke["name"].toString(),
// //         joke["sem"].toString(),
// //         joke["course_name"].toString(),
// //         joke["result"].toString(),
// //       );
// //       jokes.add(newJoke);
// //     }
// //     return jokes;
// //   }
// //
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //
// //       appBar: AppBar(
// //         title: Text('view result'),
// //
// //
// //       ),
// //
// //
// //       body: Container(
// //
// //         child:
// //         FutureBuilder(
// //           future: _getJokes(),
// //           builder: (BuildContext context, AsyncSnapshot snapshot) {
// // //              print("snapshot"+snapshot.toString());
// //             if (snapshot.data == null) {
// //               return Container(
// //                 child: Center(
// //                   child: Text("Loading..."),
// //                 ),
// //               );
// //             } else {
// //               return ListView.builder(
// //                 itemCount: snapshot.data.length,
// //                 itemBuilder: (BuildContext context, int index) {
// //                   return Padding(
// //                     padding: const EdgeInsets.all(8.0),
// //                     child: Card(
// //                       elevation: 3,
// //                       shape: RoundedRectangleBorder(
// //                         borderRadius: BorderRadius.circular(10),
// //                         side: BorderSide(color: Colors.grey.shade300),
// //                       ),
// //                       child: Padding(
// //                         padding: const EdgeInsets.all(16.0),
// //                         child: Column(
// //                           crossAxisAlignment: CrossAxisAlignment.start,
// //                           children: [
// //
// //                             SizedBox(height: 10),
// //                             _buildRow("date:", snapshot.data[index].date.toString()),
// //                             _buildRow("post_name:", snapshot.data[index].post_name.toString()),
// //                             _buildRow("name:", snapshot.data[index].name.toString()),
// //                             _buildRow("sem:", snapshot.data[index].sem.toString()),
// //                             _buildRow("course_name:", snapshot.data[index].course_name.toString()),
// //                             _buildRow("result:", snapshot.data[index].result.toString()),
// //
// //                           ],
// //                         ),
// //                       ),
// //                     ),
// //                   );
// //                 },
// //               );
// //
// //
// //             }
// //           },
// //
// //
// //         ),
// //
// //
// //
// //
// //
// //       ),);
// //   }
// //
// //   Widget _buildRow(String label, String value) {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(vertical: 4),
// //       child: Row(
// //         children: [
// //           SizedBox(
// //             width: 100,
// //             child: Text(
// //               label,
// //               style: TextStyle(
// //                 fontWeight: FontWeight.bold,
// //               ),
// //             ),
// //           ),
// //           SizedBox(width: 5),
// //           Flexible(
// //             child: Text(
// //               value,
// //               style: TextStyle(
// //                 color: Colors.grey.shade800,
// //               ),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }
// //
// // class view_result {
// //   final String id;
// //   final String date;
// //   final String post_name;
// //   final String name;
// //   final String sem;
// //   final String course_name;
// //   final String result;
// //
// //
// //   view_result(this.id,this.date,this.post_name,this.name,this.sem,this.course_name,this.result );
// // //  print("hiiiii");
// // }
// //
//
// // import 'dart:convert';
// //
// // import 'package:flutter/material.dart';
// // import 'package:shared_preferences/shared_preferences.dart';
// // import 'package:http/http.dart'as http;
// //
// //
// // class student_view_result2 extends StatelessWidget {
// //   const student_view_result2({Key? key}) : super(key: key);
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return MaterialApp(home: student_view_result2_sub(),);
// //   }
// // }
// //
// //
// // class student_view_result2_sub extends StatefulWidget {
// //   const student_view_result2_sub({Key? key}) : super(key: key);
// //
// //   @override
// //   State<student_view_result2_sub> createState() => _student_view_result2_subState();
// // }
// //
// // class _student_view_result2_subState extends State<student_view_result2_sub> {
// //
// //
// //   Future<List<view_result>> _getJokes() async {
// //     SharedPreferences prefs = await SharedPreferences.getInstance();
// //     String b = prefs.getString("lid").toString();
// //
// //     var data =
// //     await http.post(Uri.parse(prefs.getString("url").toString()+"/student_view_result"),
// //
// //     );
// //
// //     var jsonData = json.decode(data.body);
// //     List<view_result> jokes = [];
// //     for (var joke in jsonData["data"]) {
// //       print(joke);
// //       view_result newJoke = view_result(
// //         joke["id"].toString(),
// //         joke["date"],
// //         joke["post_name"].toString(),
// //         joke["name"].toString(),
// //         joke["sem"].toString(),
// //         joke["course_name"].toString(),
// //         joke["result"].toString(),
// //       );
// //       jokes.add(newJoke);
// //     }
// //     return jokes;
// //   }
// //
// //
// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //
// //       body: Container(
// //
// //         child:
// //         FutureBuilder(
// //           future: _getJokes(),
// //           builder: (BuildContext context, AsyncSnapshot snapshot) {
// // //              print("snapshot"+snapshot.toString());
// //             if (snapshot.data == null) {
// //               return Container(
// //                 child: Center(
// //                   child: Text("Loading..."),
// //                 ),
// //               );
// //             } else {
// //               return ListView.builder(
// //                 itemCount: snapshot.data.length,
// //                 itemBuilder: (BuildContext context, int index) {
// //                   return Padding(
// //                     padding: const EdgeInsets.all(8.0),
// //                     child: Card(
// //                       elevation: 3,
// //                       shape: RoundedRectangleBorder(
// //                         borderRadius: BorderRadius.circular(10),
// //                         side: BorderSide(color: Colors.grey.shade300),
// //                       ),
// //                       child: Padding(
// //                         padding: const EdgeInsets.all(16.0),
// //                         child: Column(
// //                           crossAxisAlignment: CrossAxisAlignment.start,
// //                           children: [
// //
// //                             SizedBox(height: 10),
// //                             _buildRow("date:", snapshot.data[index].date.toString()),
// //                             _buildRow("post_name:", snapshot.data[index].post_name.toString()),
// //                             _buildRow("name:", snapshot.data[index].name.toString()),
// //                             _buildRow("sem:", snapshot.data[index].sem.toString()),
// //                             _buildRow("course_name:", snapshot.data[index].course_name.toString()),
// //                             _buildRow("result:", snapshot.data[index].result.toString()),
// //
// //                           ],
// //                         ),
// //                       ),
// //                     ),
// //                   );
// //                 },
// //               );
// //
// //
// //             }
// //           },
// //
// //
// //         ),
// //
// //
// //
// //
// //
// //       ),);
// //   }
// //
// //   Widget _buildRow(String label, String value) {
// //     return Padding(
// //       padding: const EdgeInsets.symmetric(vertical: 4),
// //       child: Row(
// //         children: [
// //           SizedBox(
// //             width: 100,
// //             child: Text(
// //               label,
// //               style: TextStyle(
// //                 fontWeight: FontWeight.bold,
// //               ),
// //             ),
// //           ),
// //           SizedBox(width: 5),
// //           Flexible(
// //             child: Text(
// //               value,
// //               style: TextStyle(
// //                 color: Colors.grey.shade800,
// //               ),
// //             ),
// //           ),
// //         ],
// //       ),
// //     );
// //   }
// // }
// //
// // class view_result {
// //   final String id;
// //   final String date;
// //   final String post_name;
// //   final String name;
// //   final String sem;
// //   final String course_name;
// //   final String result;
// //
// //
// //
// //   view_result(this.id,this.date,this.post_name,this.name,this.sem,this.course_name,this.result );
// // //  print("hiiiii");
// // }
// //
//
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart' as http;
//
// class candidate_view_result2 extends StatelessWidget {
//   const candidate_view_result2({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: candidate_view_result2Sub(),
//       theme: ThemeData(
//         scaffoldBackgroundColor: Colors.white, // White background
//         primaryColor: Colors.black,
//       ),
//     );
//   }
// }
//
// class candidate_view_result2Sub extends StatefulWidget {
//   const candidate_view_result2Sub({Key? key}) : super(key: key);
//
//   @override
//   State<candidate_view_result2Sub> createState() => _candidate_view_result2SubState();
// }
//
// class _candidate_view_result2SubState extends State<candidate_view_result2Sub> {
//   Future<List<CViewResult>> _fetchResults() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     var url = prefs.getString("url").toString() + "/candidate_view_result";
//
//     var response = await http.post(Uri.parse(url));
//     var jsonData = json.decode(response.body);
//
//     List<CViewResult> results = [];
//     for (var item in jsonData["data"]) {
//       CViewResult result = CViewResult(
//         item["id"].toString(),
//         item["date"],
//         item["post_name"].toString(),
//         item["name"].toString(),
//         item["sem"].toString(),
//         item["course_name"].toString(),
//         item["result"].toString(),
//       );
//       results.add(result);
//     }
//     return results;
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       // appBar: AppBar(
//       //   title: Text("Election Results", style: TextStyle(color: Colors.black)),
//       //   backgroundColor: Colors.white,
//       //   iconTheme: IconThemeData(color: Colors.black),
//       //   elevation: 2,
//       // ),
//       body: FutureBuilder(
//         future: _fetchResults(),
//         builder: (BuildContext context, AsyncSnapshot snapshot) {
//           if (snapshot.data == null) {
//             return Center(child: CircularProgressIndicator(color: Colors.black));
//           } else {
//             return ListView.builder(
//               padding: EdgeInsets.all(10),
//               itemCount: snapshot.data.length,
//               itemBuilder: (BuildContext context, int index) {
//                 return ResultCard(snapshot.data[index]);
//               },
//             );
//           }
//         },
//       ),
//     );
//   }
// }
//
// class ResultCard extends StatelessWidget {
//   final CViewResult result;
//   ResultCard(this.result);
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: EdgeInsets.only(bottom: 15),
//       padding: EdgeInsets.all(15),
//       decoration: BoxDecoration(
//         color: Colors.grey[200], // Light grey background for the box
//         borderRadius: BorderRadius.circular(12),
//         border: Border.all(color: Colors.grey[400]!), // Grey border
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Container(
//             padding: EdgeInsets.all(10),
//             decoration: BoxDecoration(
//               color: Colors.black,
//               borderRadius: BorderRadius.circular(8),
//             ),
//             child: Text(
//               "Election Date: ${result.date}",
//               style: TextStyle(
//                 color: Colors.white,
//                 fontSize: 16,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//           ),
//           SizedBox(height: 10),
//           _buildDetailRow("Post Name", result.post_name),
//           _buildDetailRow("Candidate", result.name),
//           _buildDetailRow("Semester", result.sem),
//           _buildDetailRow("Course", result.course_name),
//           _buildDetailRow("Result", result.result, highlight: true),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildDetailRow(String label, String value, {bool highlight = false}) {
//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 6),
//       child: Row(
//         children: [
//           Expanded(
//             flex: 2,
//             child: Text(
//               "$label:",
//               style: TextStyle(
//                 fontWeight: FontWeight.bold,
//                 fontSize: 14,
//                 color: Colors.grey[700],
//               ),
//             ),
//           ),
//           Expanded(
//             flex: 3,
//             child: Text(
//               value,
//               style: TextStyle(
//                 fontSize: 14,
//                 color: highlight ? Colors.black : Colors.black87,
//                 fontWeight: highlight ? FontWeight.bold : FontWeight.normal,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
//
// class CViewResult {
//   final String id;
//   final String date;
//   final String post_name;
//   final String name;
//   final String sem;
//   final String course_name;
//   final String result;
//
//   CViewResult(this.id, this.date, this.post_name, this.name, this.sem, this.course_name, this.result);
// }



import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class candidate_view_result2 extends StatelessWidget {
  const candidate_view_result2({Key? key}) : super(key: key);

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

class candidate_view_result2Sub extends StatefulWidget {
  const candidate_view_result2Sub({Key? key}) : super(key: key);

  @override
  State<candidate_view_result2Sub> createState() => _candidate_view_result2SubState();
}

class _candidate_view_result2SubState extends State<candidate_view_result2Sub> {
  Future<List<CViewResult>> _fetchResults() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var url = prefs.getString("url").toString() + "/candidate_view_result";

    var response = await http.post(Uri.parse(url));
    var jsonData = json.decode(response.body);

    List<CViewResult> results = [];
    for (var item in jsonData["data"]) {
      CViewResult result = CViewResult(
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
  final CViewResult result;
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

class CViewResult {
  final String id;
  final String date;
  final String post_name;
  final String name;
  final String sem;
  final String course_name;
  final String lead;

  CViewResult(this.id, this.date, this.post_name, this.name, this.sem, this.course_name, this.lead);
}
