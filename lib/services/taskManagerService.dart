import 'dart:convert';

import 'package:untitled/models/taskManager.dart';
import 'package:http/http.dart' as http;

class TaskManagerServices{
  static const apibase = "https://task-manager-api3.p.rapidapi.com/";
  //crud operation on the apibase
  //create new task
  Future<TaskManager> createTaskManager(TaskManager taskm) async{
    final response = await http.post(
        Uri.parse(apibase),
        body: json.encode(taskm.toJson()),
        headers: {'Content-Type':'application/json'}
    );
    if(response.statusCode == 201){
      return TaskManager.fromJson(json.decode(response.body));
    }
    else{
      throw Exception("task cannot be created");
    }
  }
  // read task
  Future<List<TaskManager>> getAllTaskManager() async{
    final response = await http.get(Uri.parse(apibase));
    if(response.
    statusCode ==200){
      List<dynamic> maindata = json.decode(response.body);
      List<TaskManager> converteddata = maindata.map((json) =>TaskManager.fromJson(json)).toList();
      return converteddata;
    }
    else{
      throw new Exception("Data not found and cant be fetched");
    }
  }

//get one record by comment id
  Future<TaskManager> getOneTaskManager(id)async{
    final response = await http.get(Uri.parse('$apibase/$id'));
    if(response.statusCode ==200){
      final maindata = json.decode(response.body);
      TaskManager converteddata = maindata.map((json) => TaskManager.fromJson(json));
      return converteddata;
    }
    else{
      throw new Exception("Data not found and cant be fetched");
    }
  }

// update task
  Future<TaskManager> updateTaskManager(TaskManager taskm) async{
    final theid = taskm.id;
    final response = await http.put(
        Uri.parse('$apibase/$theid'),
        body: json.encode(taskm.toJson()),
        headers: {'Content-Type':'application/json'}
    );
    if(response.statusCode == 200){
      return TaskManager.fromJson(json.decode(response.body));
    }
    else{
      throw Exception("Task not updated");
    }
  }

//   delete Task
  Future<void> deleteTaskManager(int id) async{
    final response = await http.delete(
        Uri.parse('$apibase/$id')
    );
    if(response.statusCode == 200){
      return; //Comment.fromJson(json.decode(response.body))//
    }
    else{
      throw Exception("Task not updated");
    }
  }
}