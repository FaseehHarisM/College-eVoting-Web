import 'package:evottingg/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'BottomNavigation.dart';
import 'ItemsList7.dart';
import 'ItemsList8.dart';
import 'ItemsList9.dart';

void main() => runApp(student_candidate());

class student_candidate extends StatefulWidget {
  @override
  _student_candidateState createState() => _student_candidateState();
}

class _student_candidateState extends State<student_candidate> with SingleTickerProviderStateMixin {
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
                    "CANDIDATE",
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
                      Tab(child: Text("VIEW", style: TextStyle(fontFamily: "Lato", fontSize: 21))),
                      Tab(child: Text("APPLY", style: TextStyle(fontFamily: "Lato", fontSize: 21))),
                      Tab(child: Text("VIEW OWN", style: TextStyle(fontFamily: "Lato", fontSize: 21))),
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
                    ItemsList7(),
                    ItemsList8(),
                    ItemsList9(),
                  ],
                ),
              ),
            ),
          ],
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.push(context, MaterialPageRoute(
                builder: (context)=>student_candidate(
                )));
          },
          backgroundColor: Colors.black, // Background color of the button
          foregroundColor: Colors.white, // Color of the icon (foreground)
          child: Icon(Icons.people),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: CookingNavigator(),
      ),
    );
  }
}

class CookiesMasters extends StatefulWidget {
  @override
  _CookiesMastersState createState() => _CookiesMastersState();
}

class _CookiesMastersState extends State<CookiesMasters> {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black,
    );
  }
}
