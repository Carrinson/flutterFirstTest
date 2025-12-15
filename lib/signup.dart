
import 'package:flutter/material.dart';

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  TextEditingController firstname = TextEditingController();
  TextEditingController lastname = TextEditingController();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          width: 700,
          height: 500,
          color: Color.fromRGBO(0, 29, 53, 1),
          margin: EdgeInsets.all(30),
          child: Column(
            children: [
              Text("CREATE AN ACCOUNT",style: TextStyle(fontSize: 30,color: Colors.white),),
              TextField(
                decoration: InputDecoration(hintText: "Firstname", hintStyle: TextStyle(color: Colors.white,fontSize: 16)),
                controller: firstname,
                style: TextStyle(
                  color: Colors.white,
                ),

              ),
              SizedBox(
                height: 20,
              ),
              TextField(
                decoration: InputDecoration(hintText: "Lastname", hintStyle: TextStyle(color: Colors.white,fontSize: 16)),
                controller: lastname,
                style: TextStyle(
                  color: Colors.white
                ),
              ),
              SizedBox(
                height: 20,
              ),
              TextField(
                decoration: InputDecoration(hintText: "Email", hintStyle: TextStyle(color: Colors.white,fontSize: 16)),
                controller: email,
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
              SizedBox(
                height: 20,
              ),
              TextField(
                decoration: InputDecoration(hintText: "Password", hintStyle: TextStyle(color: Colors.white,fontSize: 16)),
                controller: password,
                obscureText: true,
                style: TextStyle(
                  color: Colors.white,
                ),
              ),
              SizedBox(
                height: 20, //the space between the two widget should be an height of 20
              ),
              Container(
                width: 380,
              height: 70,
              child:ElevatedButton(
                    onPressed: () {Navigator.pushNamed(context, '/login');},
                    child: Text("SignUp",
                    style: TextStyle(fontSize: 20,color: Colors.white),),
                  )
              )

            ],
          ),
        ),
      ),
    );
  }
}
