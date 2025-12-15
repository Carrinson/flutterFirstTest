

class Comment{
  final int? postId;
  final int? id;
  final String name;
  final String email;
  final String body;

  // Student.name(this.id, this.name, this.email, this.grade, this.gpa);

  Comment({
    required this.postId,
    required this.id,
    required this.name,
    required this.email,
    required this.body
  });

  //  Method to
  //Convert Json to Object
//factory is used  to Convert from Json to Object

  factory Comment.fromJson(Map<String, dynamic> json){
    return Comment(
      postId : json['postId']??0,
      id : json['id']??0,
      name : json['name'],
      email : json['email'],
      body : json['body'],
    );
  }
  //Convert Object to Json
  Map<String, dynamic> toJson() {
    return{
      'postId':postId,
      'id':id,
      'name':name,
      'email':email,
      'body':body,
    };
  }
}