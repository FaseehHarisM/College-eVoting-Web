// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart'as http;
//
//
// // void main(){
// //   runApp(student_view_rule());
// // }
//
// class student_view_rule extends StatelessWidget {
//   const student_view_rule({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       home: student_view_rule_state(),
//     );
//   }
// }
//
// class student_view_rule_state extends StatefulWidget {
//   const student_view_rule_state({Key? key,this.title="View reply"}) : super(key: key);
//
//   final String title;
//   @override
//   State<student_view_rule_state> createState() => _student_view_rule_stateState();
// }
//
// class _student_view_rule_stateState extends State<student_view_rule_state> {
//   Future<List<view_rule>> _getJokes() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String b = prefs.getString("lid").toString();
//     String url = prefs.getString("url").toString();
//
//     var data =
//     await http.post(Uri.parse(url.toString()+"/student_view_rule"),
//
//     );
//
//     var jsonData = json.decode(data.body);
//     List<view_rule> jokes = [];
//     for (var joke in jsonData["data"]) {
//       print(joke);
//       view_rule newJoke = view_rule(
//         joke["id"].toString(),
//         joke["rule"].toString(),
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
//         title: Text("view rule"),
//       ),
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
//                             _buildRow("rule:", snapshot.data[index].rule.toString()),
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
// class view_rule {
//   final String id;
//   final String rule;
//
//   view_rule(this.id,this.rule );
// //  print("hiiiii");
// }

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class StudentViewRule extends StatelessWidget {
  const StudentViewRule({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: StudentViewRuleState(),
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        primaryColor: Colors.black,
      ),
    );
  }
}

class StudentViewRuleState extends StatefulWidget {
  const StudentViewRuleState({Key? key, this.title = "View Rules"}) : super(key: key);
  final String title;

  @override
  State<StudentViewRuleState> createState() => _StudentViewRuleState();
}

class _StudentViewRuleState extends State<StudentViewRuleState> {
  Future<List<ViewRule>> _fetchRules() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String url = prefs.getString("url").toString();

    var response = await http.post(Uri.parse(url + "/student_view_rule"));
    var jsonData = json.decode(response.body);

    List<ViewRule> rules = [];
    for (var item in jsonData["data"]) {
      rules.add(ViewRule(item["id"].toString(), item["rule"].toString()));
    }
    return rules;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: Text("View Rules", style: TextStyle(color: Colors.black)),
      //   backgroundColor: Colors.white,
      //   iconTheme: IconThemeData(color: Colors.black),
      //   elevation: 2,
      // ),
      body: FutureBuilder(
        future: _fetchRules(),
        builder: (BuildContext context, AsyncSnapshot snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator(color: Colors.black));
          } else if (!snapshot.hasData || snapshot.data.isEmpty) {
            return Center(child: Text("No Rules Available.", style: TextStyle(color: Colors.black54)));
          } else {
            return ListView.builder(
              padding: EdgeInsets.all(10),
              itemCount: snapshot.data.length,
              itemBuilder: (BuildContext context, int index) {
                return RuleCard(snapshot.data[index]);
              },
            );
          }
        },
      ),
    );
  }
}

class RuleCard extends StatelessWidget {
  final ViewRule rule;
  RuleCard(this.rule);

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
          _buildDetailRow("Rule", rule.rule),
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

class ViewRule {
  final String id;
  final String rule;
  ViewRule(this.id, this.rule);
}
