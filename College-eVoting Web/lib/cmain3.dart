import 'package:evottingg/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'CList3.dart';
import 'CList4.dart';
import 'C_BottomNavigation.dart';
import 'cmain4.dart';

void main() => runApp(candidate_feedback());

class candidate_feedback extends StatefulWidget {
  @override
  _candidate_feedbackState1 createState() => _candidate_feedbackState1();
}

class _candidate_feedbackState1 extends State<candidate_feedback> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Color(0xFFFCFAF8),
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.white,
          leading: IconButton(
            icon: Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
          centerTitle: true,
          title: Text(
            "College-eVoting",
            style: TextStyle(color: Colors.black, fontFamily: "Marcellus", fontSize: 20),
          ),
          actions: <Widget>[
            IconButton(
              icon: Icon(Icons.logout, color: Colors.black),
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(
                    builder: (context)=>LoginScreen(
                    )));
              },
            )
          ],
        ),
        body: Column(
          children: <Widget>[
            Container(
              height: 150,
              color: Colors.white, // Keeping the top section white
              child: ListView(
                padding: EdgeInsets.only(left: 20),
                children: <Widget>[
                  SizedBox(height: 20),
                  Text(
                    "FEEDBACK",
                    style: TextStyle(
                      fontFamily: "Lato", // Use the defined font family
                      fontWeight: FontWeight.bold, // Ensures "Lato-Black.ttf" is used
                      fontSize: 30,
                    ),
                  ),                  SizedBox(height: 20),
                  TabBar(
                    controller: _tabController,
                    indicator: BoxDecoration(), // Remove indicator line
                    isScrollable: true,
                    labelColor: Colors.black,
                    unselectedLabelColor: Color(0xff515c6f),
                    labelPadding: EdgeInsets.only(right: 45),
                    tabs: <Widget>[
                      Tab(child: Text("COMPLAINT", style: TextStyle(fontFamily: "Lato", fontSize: 21))),
                      Tab(child: Text("REVIEW", style: TextStyle(fontFamily: "Lato", fontSize: 21))),
                      // Tab(child: Text("POST", style: TextStyle(fontFamily: "Lato", fontSize: 21))),
                    ],
                  )
                ],
              ),
            ),
            Expanded(
              child: Container(
                color: Colors.white,
                child: TabBarView(
                  controller: _tabController,
                  children: [
                    CList3(),
                    CList4(),
                    // ItemsList2(),
                    // ItemsList3(),
                  ],
                ),
              ),
            ),

          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(
                builder: (context)=>candidate_others(
                )));
          },
          backgroundColor: Colors.black, // Background color of the button
          foregroundColor: Colors.white, // Color of the icon (foreground)
          child: Icon(Icons.people),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: C_CookingNavigator(),
      ),
    );
  }
}

class C_CookiesMasters extends StatefulWidget {
  @override
  _C_CookiesMastersState createState() => _C_CookiesMastersState();
}

class _C_CookiesMastersState extends State<C_CookiesMasters> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
    );
  }
}
