// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart'as http;
//
// class candidate_view_student extends StatelessWidget {
//   const candidate_view_student({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: candidate_view_student_sub(),
//     );
//   }
// }
//
//
// class candidate_view_student_sub extends StatefulWidget {
//   const candidate_view_student_sub({Key? key}) : super(key: key);
//
//   @override
//   State<candidate_view_student_sub> createState() => _candidate_view_student_subState();
// }
//
// class _candidate_view_student_subState extends State<candidate_view_student_sub> {
//
//
//   Future<List<view_student>> _getJokes() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String b = prefs.getString("lid").toString();
//
//     var data =
//     await http.post(Uri.parse(prefs.getString("url").toString()+"/candidate_view_student"),
//
//     );
//
//     var jsonData = json.decode(data.body);
//     List<view_student> jokes = [];
//     for (var joke in jsonData["data"]) {
//       print(joke);
//       view_student newJoke = view_student(
//         joke["id"].toString(),
//         joke["name"],
//         joke["phone"].toString(),
//         joke["email"].toString(),
//         joke["course_name"].toString(),
//         joke["department_name"].toString(),
//         joke["start_year"].toString(),
//         joke["end_year"].toString(),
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
//
//       appBar: AppBar(
//         title: Text('view student'),
//
//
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
//                             _buildRow("name:", snapshot.data[index].name.toString()),
//                             _buildRow("phone:", snapshot.data[index].phone.toString()),
//                             _buildRow("email:", snapshot.data[index].email.toString()),
//                             _buildRow("course_name:", snapshot.data[index].course_name.toString()),
//                             _buildRow("department_name:", snapshot.data[index].department_name.toString()),
//                             _buildRow("start_year:", snapshot.data[index].start_year.toString()),
//                             _buildRow("end_year:", snapshot.data[index].end_year.toString()),
//
//                           ],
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
// class view_student {
//   final String id;
//   final String name;
//   final String phone;
//   final String email;
//   final String course_name;
//   final String department_name;
//   final String start_year;
//   final String end_year;
//
//
//   view_student(this.id,this.name,this.phone,this.email,this.course_name,this.department_name,this.start_year,this.end_year );
// //  print("hiiiii");
// }
//


import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class CandidateViewStudent extends StatelessWidget {
  const CandidateViewStudent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: CandidateViewStudentSub(),
    );
  }
}

class CandidateViewStudentSub extends StatefulWidget {
  const CandidateViewStudentSub({Key? key}) : super(key: key);

  @override
  State<CandidateViewStudentSub> createState() => _CandidateViewStudentSubState();
}

class _CandidateViewStudentSubState extends State<CandidateViewStudentSub> {
  Future<List<Student>> _fetchStudents() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String url = prefs.getString("url").toString();

    var response = await http.post(Uri.parse(url + "/candidate_view_student"));
    var jsonData = json.decode(response.body);

    List<Student> students = [];
    for (var item in jsonData["data"]) {
      students.add(Student(
        item["id"].toString(),
        item["name"],
        item["phone"].toString(),
        item["email"].toString(),
        item["course_name"].toString(),
        item["department_name"].toString(),
        item["start_year"].toString(),
        item["end_year"].toString(),
      ));
    }
    return students;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFCFAF8),
      // appBar: AppBar(
      //   title: Text("View Students", style: TextStyle(color: Colors.black)),
      //   backgroundColor: Colors.white,
      //   iconTheme: IconThemeData(color: Colors.black),
      //   elevation: 2,
      // ),
      body: FutureBuilder(
        future: _fetchStudents(),
        builder: (BuildContext context, AsyncSnapshot snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator(color: Colors.black));
          } else if (!snapshot.hasData || snapshot.data.isEmpty) {
            return Center(child: Text("No students available.", style: TextStyle(color: Colors.black54)));
          } else {
            return ListView.builder(
              padding: EdgeInsets.all(10),
              itemCount: snapshot.data.length,
              itemBuilder: (BuildContext context, int index) {
                return StudentCard(snapshot.data[index]);
              },
            );
          }
        },
      ),
    );
  }
}

class StudentCard extends StatelessWidget {
  final Student student;
  StudentCard(this.student);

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
          _buildDetailRow("Name", student.name),
          _buildDetailRow("Phone", student.phone),
          _buildDetailRow("Email", student.email),
          _buildDetailRow("Course", student.courseName),
          _buildDetailRow("Department", student.departmentName),
          _buildDetailRow("Start Year", student.startYear),
          _buildDetailRow("End Year", student.endYear),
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

class Student {
  final String id;
  final String name;
  final String phone;
  final String email;
  final String courseName;
  final String departmentName;
  final String startYear;
  final String endYear;

  Student(this.id, this.name, this.phone, this.email, this.courseName, this.departmentName, this.startYear, this.endYear);
}

