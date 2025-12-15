
class Student{
  final int id;
  final String name;
  final String email;
  final String grade;
  final double gpa;

  // Student.name(this.id, this.name, this.email, this.grade, this.gpa);

  Student({
    required this.id,
    required this.name,
    required this.email,
    required this.grade,
    required this.gpa
});

  //  Method to
  //Convert Json to Object
//factory is used  to Convert from Json to Object

factory Student.fromJson(Map<String, dynamic> json){
    return Student(
      id : json['id'],
      name : json['name'],
      email : json['email'],
      grade : json['grade'],
      gpa : json['gpa'].toDouble(),
    );
}
    //Convert Object to Json
  Map<String, dynamic> toJson() {
  return{
    'id':id,
    'name':name,
    'email':email,
    'grade':grade,
    'gpa':gpa,
  };
}
}