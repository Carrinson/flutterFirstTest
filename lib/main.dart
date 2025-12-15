import 'package:flutter/material.dart';
import 'package:untitled/frontend/comment.dart';
import 'package:untitled/home.dart';
import 'package:untitled/login.dart';
import 'package:untitled/signup.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget{
  Widget build(BuildContext context){
    return MaterialApp(
      title: "This is aptech app",
      theme: ThemeData.dark(),
      initialRoute: '/login',
      routes: {
        '/': (context) => Comments(),
        '/login': (context) =>Login(),
        // '/test':(cotext) => CustomContainer(),
        '/signup':(context) =>Signup()
      },
      debugShowCheckedModeBanner: false,
    );

  }


}


//
// class CustomContainer extends StatelessWidget {
//   Widget build(BuildContext ctx){
//     return Container(
//       width: MediaQuery.of(ctx).size.width,
//       height: MediaQuery.of(ctx).size.height,
//       color: Color.fromRGBO(255, 231, 231, 1),
//       padding: EdgeInsets.zero,
//       alignment: Alignment.topLeft,
//       //Box decoration is a widget
//       decoration: BoxDecoration(
//         //if color is used before there is no need of it inside the box decoration
//         color: Colors.purple,
//         border: Border.symmetric(),
//         borderRadius: BorderRadius.only(topLeft: Radius.zero,topRight: Radius.circular(20)),
//       ),
//       //Text is a Widget
//       child: Text("Welcome to the world of flutter"),
//     );
//   }
// }


