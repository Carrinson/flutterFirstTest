import 'dart:convert';

import 'package:untitled/models/student.dart';
import 'package:http/http.dart' as http;

class StudentServices{
   static const apibase = "https://placeholder.typicode.com";
  //crud operation on the apibase
Future<List<Student>> getAllStudents() async{
  final response = await http.get(Uri.parse(apibase));
  if(response.statusCode ==200){
    List<dynamic> maindata = json.decode(response.body);
    List<Student> converteddata = maindata.map((json) =>Student(
      id : json['id'],
      name : json['name'],
      email : json['email'],
      grade : json['grade'],
      gpa : json['gpa'].toDouble(),
    )).toList();
    return converteddata;
  }
  else{
    throw new Exception("Data not found and cant be fetched");
  }
}

//one record
Future<Student> getOneStudents(id)async{
  final response = await http.get(Uri.parse(apibase+'/' + id));
  if(response.statusCode ==200){
    final maindata = json.decode(response.body);
    Student converteddata = maindata.map((json) => Student(
      id : json['id'],
      name : json['name'],
      email : json['email'],
      grade : json['grade'],
      gpa : json['gpa'].toDouble()));
    return converteddata;
  }
  else{
    throw new Exception("Data not found and cant be fetched");
  }
}
}