// import 'dart:convert';
//
// import 'package:flutter/material.dart';
// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:http/http.dart'as http;
//
//
// class student_view_post extends StatelessWidget {
//   const student_view_post({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(home: student_view_post_sub(),);
//   }
// }
//
//
// class student_view_post_sub extends StatefulWidget {
//   const student_view_post_sub({Key? key}) : super(key: key);
//
//   @override
//   State<student_view_post_sub> createState() => _student_view_post_subState();
// }
//
// class _student_view_post_subState extends State<student_view_post_sub> {
//
//   Future<List<view_post>> _getJokes() async {
//     SharedPreferences prefs = await SharedPreferences.getInstance();
//     String b = prefs.getString("lid").toString();
//
//     var data =
//     await http.post(Uri.parse(prefs.getString("url").toString()+"/student_view_post"),
//
//     );
//
//     var jsonData = json.decode(data.body);
//     List<view_post> jokes = [];
//     for (var joke in jsonData["data"]) {
//       print(joke);
//       view_post newJoke = view_post(
//         joke["id"].toString(),
//         joke["pname"],
//         joke["details"].toString(),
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
//         title: Text("view post"),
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
//                             _buildRow("pname:", snapshot.data[index].pname.toString()),
//                             _buildRow("details:", snapshot.data[index].details.toString()),
//                             Row(children: [
//                               ElevatedButton(
//                                 // textColor: Colors.white,
//                                 // color: Colors.blue,
//                                 child: Text('APPLY'),
//                                 onPressed: () async {
//                                   SharedPreferences p = await SharedPreferences.getInstance();
//                                   String? eid=p.getString("eid");
//                                   String? lid=p.getString("lid");
//                                   String? pid=snapshot.data[index].id.toString();
//
//                                   var data =
//                                   await http.post(Uri.parse(p.getString("url").toString()+"/student_apply_candidate"),
//                                       body: {"eid":eid,"lid":lid,"pid":pid});
//
//                                 },
//                               ),
//                             ],)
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
// class view_post {
//   final String id;
//   final String pname;
//   final String details;
//
//
//   view_post(this.id,this.pname,this.details  );
// //  print("hiiiii");
// }

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;

class student_view_post extends StatelessWidget {
  const student_view_post({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: student_view_postSub(),
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white, // White background
        primaryColor: Colors.black,
      ),
    );
  }
}

class student_view_postSub extends StatefulWidget {
  const student_view_postSub({Key? key}) : super(key: key);

  @override
  State<student_view_postSub> createState() => _student_view_postSubState();
}

class _student_view_postSubState extends State<student_view_postSub> {
  Future<List<ViewPost>> _fetchPosts() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    var url = prefs.getString("url").toString() + "/student_view_post";

    var response = await http.post(Uri.parse(url));
    var jsonData = json.decode(response.body);

    List<ViewPost> posts = [];
    for (var item in jsonData["data"]) {
      ViewPost post = ViewPost(
        item["id"].toString(),
        item["pname"],
        item["details"].toString(),
      );
      posts.add(post);
    }
    return posts;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // appBar: AppBar(
      //   title: Text("View Posts", style: TextStyle(color: Colors.black)),
      //   backgroundColor: Colors.white,
      //   iconTheme: IconThemeData(color: Colors.black),
      //   elevation: 2,
      // ),
      body: FutureBuilder(
        future: _fetchPosts(),
        builder: (BuildContext context, AsyncSnapshot snapshot) {
          if (snapshot.data == null) {
            return Center(child: CircularProgressIndicator(color: Colors.black));
          } else {
            return ListView.builder(
              padding: EdgeInsets.all(10),
              itemCount: snapshot.data.length,
              itemBuilder: (BuildContext context, int index) {
                return PostCard(snapshot.data[index]);
              },
            );
          }
        },
      ),
    );
  }
}

class PostCard extends StatelessWidget {
  final ViewPost post;
  PostCard(this.post);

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
              "Post: ${post.pname}",
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(height: 10),
          _buildDetailRow("Details", post.details),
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
                "APPLY",
                style: TextStyle(color: Colors.white),
              ),
              onPressed: () async {
                SharedPreferences prefs = await SharedPreferences.getInstance();
                String? eid = prefs.getString("eid");
                String? lid = prefs.getString("lid");
                String pid = post.id.toString();
                String url = prefs.getString("url").toString() + "/student_apply_candidate";

                // Show confirmation dialog
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return AlertDialog(
                      title: Text("Confirm Application"),
                      content: Text("Are you sure you want to apply for this position?"),
                      actions: [
                        TextButton(
                          onPressed: () {
                            Navigator.of(context).pop(); // Close dialog
                          },
                          child: Text("Cancel"),
                        ),
                        ElevatedButton(
                          onPressed: () async {
                            Navigator.of(context).pop(); // Close dialog
                            // Proceed with HTTP request
                            var response = await http.post(
                              Uri.parse(url),
                              body: {"eid": eid, "lid": lid, "pid": pid},
                            );

                            // Show success/failure message
                            showDialog(
                              context: context,
                              builder: (BuildContext context) {
                                return AlertDialog(
                                  title: Text(response.statusCode == 200 ? "Success" : "Error"),
                                  content: Text(response.statusCode == 200
                                      ? "Application submitted successfully."
                                      : "Failed to submit application."),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.of(context).pop();
                                      },
                                      child: Text("OK"),
                                    ),
                                  ],
                                );
                              },
                            );
                          },
                          child: Text("Confirm"),
                        ),
                      ],
                    );
                  },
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

class ViewPost {
  final String id;
  final String pname;
  final String details;

  ViewPost(this.id, this.pname, this.details);
}
