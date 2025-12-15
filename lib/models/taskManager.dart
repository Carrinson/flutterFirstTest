

class TaskManager{
  final int id;
  final String title;
  final String desc;

  // Student.name(this.id, this.name, this.email, this.grade, this.gpa);

  TaskManager({
    required this.id,
    required this.title,
    required this.desc
  });

  //  Method to
  //Convert Json to Object
//factory is used  to Convert from Json to Object

  factory TaskManager.fromJson(Map<String, dynamic> json){
    return TaskManager(
      id : json['id'],
      title : json['title'],
      desc : json['desc'].toDouble(),
    );
  }
  //Convert Object to Json
  Map<String, dynamic> toJson() {
    return{
      'id':id,
      'title':title,
      'desc':desc,
    };
  }
}