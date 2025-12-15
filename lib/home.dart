

import 'package:flutter/material.dart';

class Home extends StatefulWidget{
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
int weight = 100;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Container(
          width: 600,
          height: 900,
          color: Color(0xf0C2B4E),
          child: Column(
            children: [
              Container(
                child: Text("BMI CALCULATOR",
                style: TextStyle(fontSize: 40),) ,
              ),
              SizedBox(
                height: 35,
              ),
              Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Color.fromRGBO(0, 29, 53, 1) ,
                    ),
                    width: 120,
                    height: 120,
                    alignment: Alignment.center,
                  margin: EdgeInsets.only(left: 80),
                  padding: EdgeInsets.all(13),
                  child: Column(
                    children: [
                      Image.asset(
                        "assets/icons/male.png",
                      ),
                      Text("Male",
                      style: TextStyle(fontSize: 21),)
                    ]


                  )

                  ),
                  SizedBox(
                    width: 160,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      color: Color.fromRGBO(0, 29, 53, 1),
                    ),
                    padding: EdgeInsets.all(18),
                    width: 120,
                    height: 120,
                    margin: EdgeInsets.only(left: 60),
                    child: Column(
                    children: [
                      Image.asset(
                        "assets/icons/female.png",
                      ),
                      Text("Female",style: TextStyle(fontSize: 21),)
    ],
    ) 
                    
                  ),
                ],
              ),
              Container(
                width: 500,
                height: 140,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              color: Color.fromRGBO(0, 29, 53, 1),
            ),
            margin: EdgeInsets.only(top: 16),

            child: Column(
                children:  [
                  Text('Height', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text('174cm', style: TextStyle(fontSize: 44, color: Colors.grey)),
                 Slider(value: 174,
                     min:120,
                     max:220,
                     activeColor: Colors.pink,
                     inactiveColor:Colors.white,
                     onChanged: (value) {})
                ],
              ),
              ),
             SizedBox(
               width: 20,
             ),
        Container(
          child: Row(
            children: [
              Container(
                height: 160,
                width: 180,
                decoration: BoxDecoration(color: Color.fromRGBO(0, 29, 53, 1),borderRadius: BorderRadius.circular(10)),
                alignment: Alignment.center,
                margin: EdgeInsets.only(left: 100 ,top: 10),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text("WEIGHT",style: TextStyle(color: Colors.white,fontSize: 20),),
                    Text("60",style: TextStyle(color: Colors.white,fontSize: 40,fontWeight: FontWeight.bold),),
                    Row(
                      children: [
                        Image.asset("assets/icons/minus.png",width: 97,height: 41,fit: BoxFit.contain,),
                        Image.asset("assets/icons/plus.png",width: 60,height: 41,fit: BoxFit.contain,),

                      ],
                    )
                  ],
                ),
              ),
              SizedBox(width: 25,),
              Container(
                height: 160,
                width: 180,
                decoration: BoxDecoration(color: Color.fromRGBO(0, 29, 53, 1),borderRadius: BorderRadius.circular(10)),
                alignment: Alignment.center,
                margin: EdgeInsets.only(left: 20 ,top: 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text("AGE",style: TextStyle(color: Colors.white,fontSize: 20),),
                    Text("19",style: TextStyle(color: Colors.white,fontSize: 40,fontWeight: FontWeight.bold),),
                    Row(
                      children: [
                        Image.asset("assets/icons/minus.png",width: 97,height: 41,fit: BoxFit.contain,),
                        Image.asset("assets/icons/plus.png",width: 60,height: 41,fit: BoxFit.contain,),

                      ],
                    )
                  ],
                ),
              )
            ],
          ),
        ),
        SizedBox(
          height: 20,
        ),
              Container(
                width: 500,
                height: 50,
                  color: Color.fromRGBO(0, 29, 53, 1),
                child: Text("Calculate",
                    style: TextStyle(fontSize: 30)
                ),
                alignment: Alignment.center,

              )
            ],
          ),
        ),
      ),
    );
  }
}

