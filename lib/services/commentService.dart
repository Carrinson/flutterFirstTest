import 'dart:convert';

import 'package:untitled/models/comments.dart';
import 'package:http/http.dart' as http;

class CommentServices{
  static const apibase = "https://jsonplaceholder.typicode.com/comments";
  //crud operation on the apibase
  //create new comments
  Future<Comment> createComment(Comment comm) async{
    final response = await http.post(
        Uri.parse(apibase),
        body: json.encode(comm.toJson()),
        headers: {'Content-Type':'application/json'}
    );
    if(response.statusCode == 201){
      return Comment.fromJson(json.decode(response.body));
    }
    else{
      throw Exception("comment cannot be created");
    }
  }
  // read comment
  Future<List<Comment>> getAllComments() async{
    final response = await http.get(Uri.parse(apibase));
    if(response.statusCode ==200){
      List<dynamic> maindata = json.decode(response.body);
      List<Comment> converteddata =
      maindata.map((json) =>Comment.fromJson(json)).toList();
      return converteddata;
    }
    else{
      throw new Exception("Data not found and cant be fetched");
    }
  }

//get one record by comment id
  Future<Comment> getOneComment(commentid)async{
    final response = await http.get(Uri.parse('$apibase/$commentid'));
    if(response.statusCode ==200){
      final maindata = json.decode(response.body);
      Comment converteddata = maindata.map((json) => Comment.fromJson(json));
      return converteddata;
    }
    else{
      throw new Exception("Data not found and cant be fetched");
    }
  }

// update comments
  Future<Comment> updateComment(Comment comm) async{
    final theid = comm.id;
    final response = await http.put(
        Uri.parse('$apibase/$theid'),
        body: json.encode(comm.toJson()),
        headers: {'Content-Type':'application/json'}
    );
    if(response.statusCode == 200){
      return Comment.fromJson(json.decode(response.body));
    }
    else{
      throw Exception("comment not updated");
    }
  }

//   delete comment
  Future<void> deleteComment(int id) async{
    final response = await http.delete(
        Uri.parse('$apibase/$id')
    );
    if(response.statusCode == 200){
      return; //Comment.fromJson(json.decode(response.body))//
    }
    else{
      throw Exception("comment not updated");
    }
  }
}