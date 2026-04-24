import 'package:flutter/material.dart';

import 'Candidate_change_password.dart';
import 'Candidate_send_complaint.dart';
import 'Candidate_send_review.dart';
import 'Candidate_view_other_candidates.dart';
import 'Candidate_view_reply.dart';
import 'Candidate_view_result.dart';
import 'Candidate_view_student.dart';
import 'Login.dart';
import 'Student_view_own_candidate.dart';


void main(){
  runApp(candidate_home());
}

class candidate_home extends StatelessWidget {
  const candidate_home({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: candidate_home_sub(),
    );
  }
}


class candidate_home_sub extends StatefulWidget {
  const candidate_home_sub({Key? key}) : super(key: key);

  @override
  State<candidate_home_sub> createState() => _candidate_home_subState();
}

class _candidate_home_subState extends State<candidate_home_sub> {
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
            title: Text("View Students"),
            leading: new Icon(Icons.poll),
            onTap: (){
              Navigator.push(context, MaterialPageRoute(
                  builder: (context)=>CandidateViewStudent(
                  )));
            },
          ),
          ListTile(
            title: Text("Other Candidates"),
            leading: new Icon(Icons.people_alt),
            onTap: (){
              Navigator.push(context, MaterialPageRoute(
                  builder: (context)=>CandidateViewOtherCandidates(
                  )));
            },
          ),
          ListTile(
            title:Text("View Result"),
            leading: new Icon(Icons.auto_graph_sharp),
            onTap: (){
              Navigator.push(context, MaterialPageRoute(
                  builder: (context)=>candidate_view_result2(
                  )));
            },
          ),
          ListTile(
            title:Text("Send Review"),
            leading: new Icon(Icons.auto_graph_sharp),
            onTap: (){
              Navigator.push(context, MaterialPageRoute(
                  builder: (context)=>CSendReviewScreen(
                  )));
            },
          ),
          ListTile(
            title:Text("Send Complaint"),
            leading: new Icon(Icons.auto_graph_sharp),
            onTap: (){
              Navigator.push(context, MaterialPageRoute(
                  builder: (context)=>CSendComplaintScreen(
                  )));
            },
          ),
          ListTile(
            title:Text("View Reply"),
            leading: new Icon(Icons.auto_graph_sharp),
            onTap: (){
              Navigator.push(context, MaterialPageRoute(
                  builder: (context)=>CUserViewReply(
                  )));
            },
          ),
          ListTile(
            title:Text("Change Password"),
            leading: new Icon(Icons.password),
            onTap: (){
              Navigator.push(context, MaterialPageRoute(
                  builder: (context)=>CChangePasswordScreen(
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
          ListTile(
            title:Text("View Own"),
            leading: new Icon(Icons.logout),
            onTap: (){
              Navigator.push(context, MaterialPageRoute(
                  builder: (context)=>StudentViewOwnCandidates(
                  )));
            },
          ),

        ],
      ),),
    );
  }
}
