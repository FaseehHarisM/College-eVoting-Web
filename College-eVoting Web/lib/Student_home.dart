import 'package:evottingg/Login.dart';
import 'package:evottingg/Student_send_complaint.dart';
import 'package:evottingg/Student_view_result.dart';
import 'package:flutter/material.dart';

import 'Student_change_password.dart';
import 'Student_send_review.dart';
import 'Student_view_candidates.dart';
import 'Student_view_election.dart';
import 'Student_view_reply.dart';
import 'Student_view_rule.dart';


void main(){
  runApp(student_home());
}

class student_home  extends StatelessWidget {
  const student_home ({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: student_home_sub(),
    );
  }
}


class student_home_sub extends StatefulWidget {
  const student_home_sub({Key? key}) : super(key: key);

  @override
  State<student_home_sub> createState() => _student_home_subState();
}

class _student_home_subState extends State<student_home_sub> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home page"),
      ),
      body: Center(child: Text("Welcome to Home page"),),
      drawer: Drawer(child: Column(
        children: [
          ListTile(
            title: Text("Election"),
            leading: new Icon(Icons.poll),
            onTap: (){
              Navigator.push(context, MaterialPageRoute(
                  builder: (context)=>StudentViewElection(
                    )));
            },
          ),
          ListTile(
            title:Text("Rules"),
            leading: new Icon(Icons.chat),
            onTap: (){
              Navigator.push(context, MaterialPageRoute(
                  builder: (context)=>StudentViewRule(
                  )));
            },
          ),
          ListTile(
            title: Text("Candidates"),
            leading: new Icon(Icons.people_alt),
            onTap: (){
              Navigator.push(context, MaterialPageRoute(
                  builder: (context)=>StudentViewCandidates(
                  )));
            },
          ),
          ListTile(
            title:Text("View Result"),
            leading: new Icon(Icons.auto_graph_sharp),
            onTap: (){
              Navigator.push(context, MaterialPageRoute(
                  builder: (context)=>student_view_result2(
                  )));
            },
          ),
          ListTile(
            title:Text("Send Review"),
            leading: new Icon(Icons.reviews),
            onTap: (){
              Navigator.push(context, MaterialPageRoute(
                  builder: (context)=>SendReviewScreen(
                  )));
            },
          ),
          ListTile(
            title:Text("Complaint"),
            leading: new Icon(Icons.chat),
            onTap: (){
              Navigator.push(context, MaterialPageRoute(
                  builder: (context)=>UserViewReply(
                  )));
            },
          ),
          ListTile(
            title:Text("Change Password"),
            leading: new Icon(Icons.password),
            onTap: (){
              Navigator.push(context, MaterialPageRoute(
                  builder: (context)=>ChangePasswordScreen(
                  )));
            },
          ),
          ListTile(
            title:Text("Logout"),
            leading: new Icon(Icons.logout),
            onTap: (){
              Navigator.push(context, MaterialPageRoute(
                  builder: (context)=>login_page(
                  )));
            },
          ),

        ],
      ),),
    );
  }
}
