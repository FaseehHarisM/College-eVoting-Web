import 'package:flutter/material.dart';

import 'Student_change_password.dart';
import 'main2.dart';
import 'main3.dart';
import 'main4.dart';

class CookingNavigator extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
        shape: CircularNotchedRectangle(),
        notchMargin: 8.0,
        color: Colors.transparent,
        elevation: 9.0,
        clipBehavior: Clip.antiAlias,
        child: Container(
            height: 60.0,
            decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(25.0),
                    topRight: Radius.circular(25.0)
                ),
                color: Colors.white
            ),
            child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                      height: 50.0,
                      width: MediaQuery.of(context).size.width /2 - 20.0,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: <Widget>[
                         // GestureDetector(
                         //   child:  Hero(
                         //       tag: 'assets/ballot.png',
                         //       child: Container(
                         //           height: 85.0,
                         //           width: 85.0,
                         //           decoration: BoxDecoration(
                         //               image: DecorationImage(
                         //                   image: AssetImage('assets/ballot.png'),
                         //                   fit: BoxFit.contain)))),
                         //   onTap: (){
                         //     print("evotimg.......");
                         //   },
                         // ),
                          IconButton(onPressed: () {
                            Navigator.push(context, MaterialPageRoute(
                                builder: (context)=>MyApp_Stud(
                                )));
                          }, icon: Icon(Icons.home_sharp),),
                          IconButton(onPressed: () {
                            Navigator.push(context, MaterialPageRoute(
                                builder: (context)=>student_view_result(
                                )));
                          }, icon: Icon(Icons.poll_sharp),),

                        ],
                      )
                  ),
                  Container(
                      height: 50.0,
                      width: MediaQuery.of(context).size.width /2 - 20.0,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: <Widget>[
                          IconButton(onPressed: () {
                            Navigator.push(context, MaterialPageRoute(
                                builder: (context)=>student_feedback(
                                )));
                          }, icon: Icon(Icons.chat_sharp),),
                          IconButton(onPressed: () {
                            Navigator.push(context, MaterialPageRoute(
                                builder: (context)=>ChangePasswordScreen(
                                )));
                          }, icon: Icon(Icons.change_circle_sharp),),
                        ],
                      )
                  ),
                ]
            )
        )
    );
  }
}
