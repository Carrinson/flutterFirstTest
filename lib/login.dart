
import 'package:flutter/material.dart';

//stful for short cur to create StatefulWidget
//Stless for short cut to create StatelessWidth
class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  
  TextEditingController username = TextEditingController();
  TextEditingController password = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          width: 650,
          height: 500,
          decoration: BoxDecoration(color: Color.fromRGBO(0, 29, 53, 1),
              borderRadius: BorderRadius.circular(10)),
          child: Column(
            children: [
              Image.asset(
                "assets/icons/padlock.png",
              fit: BoxFit.cover,
              ),
              SizedBox(
                height: 50,
              ),
              TextField(
                decoration: InputDecoration(hintText: "Username", hintStyle: TextStyle(color: Colors.white,fontSize: 16)),
                controller: username,
                style: TextStyle(
                  color: Colors.white,
                ),//TextStyle
                // decoration: InputDecoration(
                //   icon: Icons.abc)
                ),
              SizedBox(
                height: 20,
              ),//Sized Box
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
                  height: 60,
                  child:ElevatedButton(
                    onPressed: () {Navigator.pushNamed(context, "/");},
                    child: Text("Login",
                      style: TextStyle(fontSize: 20,color: Colors.white),),
                  )
              ),
              SizedBox(
                height: 20, //the space between the two widget should be an height of 20
              ),
              GestureDetector(
                onTap: () {Navigator.pushNamed(context, '/signup');},
                child:Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Have An Account?"),
                    Text("SignUp", style: TextStyle(
                      color: Color.fromRGBO(1, 83, 134, 1.0),
                      fontWeight: FontWeight.bold,)
                    )
                  ],
                ),
              ),
            ],//Children
          ) ,//Column
        ),//Container
      ),//Center
    );//Scaffold
  }
}
