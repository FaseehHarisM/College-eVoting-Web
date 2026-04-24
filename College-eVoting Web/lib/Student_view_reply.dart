import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:http/http.dart' as http;
import 'Student_send_complaint.dart';

class UserViewReply extends StatefulWidget {
  const UserViewReply({Key? key, this.title = "View Reply"}) : super(key: key);
  final String title;

  @override
  _UserViewReplyState createState() => _UserViewReplyState();
}

class _UserViewReplyState extends State<UserViewReply> {
  Future<List<Reply>> _fetchReplies() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String lid = prefs.getString("lid").toString();
    String url = prefs.getString("url").toString();

    var response = await http.post(
      Uri.parse(url + "/student_view_reply"),
      body: {"lid": lid},
    );

    var jsonData = json.decode(response.body);
    List<Reply> replies = [];
    for (var item in jsonData["data"]) {
      replies.add(Reply(
        item["id"].toString(),
        item["complaint"],
        item["date"].toString(),
        item["reply"].toString(),
        item["reply_date"].toString(),
      ));
    }
    return replies;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFCFAF8),
      // appBar: AppBar(
      //   title: Text("View Reply", style: TextStyle(color: Colors.black)),
      //   backgroundColor: Colors.white,
      //   iconTheme: IconThemeData(color: Colors.black),
      //   elevation: 2,
      // ),
      body: FutureBuilder(
        future: _fetchReplies(),
        builder: (BuildContext context, AsyncSnapshot snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator(color: Colors.black));
          } else if (!snapshot.hasData || snapshot.data.isEmpty) {
            return Center(child: Text("No replies available.", style: TextStyle(color: Colors.black54)));
          } else {
            return ListView.builder(
              padding: EdgeInsets.all(10),
              itemCount: snapshot.data.length,
              itemBuilder: (BuildContext context, int index) {
                return ReplyCard(snapshot.data[index]);
              },
            );
          }
        },
      ),
      // floatingActionButton: FloatingActionButton(
      //   backgroundColor: Colors.black,
      //   child: Icon(Icons.add, color: Colors.white),
      //   onPressed: () {
      //     Navigator.push(context, MaterialPageRoute(builder: (context) => SendComplaintScreen()));
      //   },
      // ),
    );
  }
}

class ReplyCard extends StatelessWidget {
  final Reply reply;
  ReplyCard(this.reply);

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
          _buildDetailRow("Complaint Date", reply.complaintDate),
          _buildDetailRow("Complaint", reply.complaint),
          _buildDetailRow("Reply", reply.reply),
          _buildDetailRow("Reply Date", reply.replyDate),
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

class Reply {
  final String id;
  final String complaint;
  final String complaintDate;
  final String reply;
  final String replyDate;

  Reply(this.id, this.complaint, this.complaintDate, this.reply, this.replyDate);
}
