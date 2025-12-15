import 'package:flutter/material.dart';
import 'package:untitled/models/comments.dart';
import 'package:untitled/services/commentService.dart';

class Comments extends StatefulWidget {
  const Comments({super.key});

  @override
  State<Comments> createState() => _CommentState();
}

class _CommentState extends State<Comments> {
  bool isloading = false;

  List<Comment> allcomments = [];

  var comservice = CommentServices();

  @override
  void initState(){
    // TODO: implement initState
    super.initState();
    loadComments();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("All comments")),
      body: isloading
           ? Center(child: CircularProgressIndicator(),)
           : ListView.builder(
              itemCount: allcomments.length,
              itemBuilder: (context, int index) {
                final onecomment = allcomments[index];
                return Card(
                  color: Colors.purple,
                  margin: EdgeInsets.symmetric(
                    vertical: 10.0,
                    horizontal: 10.0,
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                        backgroundColor: Colors.blue,
                        child: Text(
                          '${index + 1}',
                         style: TextStyle(
                           color: Colors.black54,
                           fontWeight: FontWeight.bold,
                         ),
                        ),
                    ),
                    title: Text(
                      onecomment.name,
                      style: TextStyle(
                        color: Colors.deepOrange,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      textAlign: TextAlign.center,
                    ),
                    subtitle: Column(
                      children: [
                        Text(
                          onecomment.email,
                          style: TextStyle(
                            color: Colors.blueAccent,
                            fontWeight: FontWeight.bold
                          ),
                        ),
                        SizedBox(height: 20,),
                        Text(
                          onecomment.body,
                          style: TextStyle(
                              color: Colors.blueAccent,
                              fontWeight: FontWeight.bold
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        )
                      ],
                    ),
                    trailing: PopupMenuButton(
                        itemBuilder: (context) => [
                          PopupMenuItem(
                            value: "view",
                            child: ListTile(
                                leading: Icon(Icons.view_carousel),
                                title: Text("View"),
                            ),
                            onTap: (){
                              Navigator.pop(context);
                            },

                          ),

                          PopupMenuItem(
                            value: "view",
                            child: ListTile(
                                leading: Icon(Icons.delete),
                                title: Text("Delete"),
                            ),
                            onTap: (){
                              Navigator.pop(context);
                            },

                          ),
                        ]
                  ),
                ));
              },
            ),
    );
  }

  Future<void> loadComments() async {
    setState(() {
      isloading = false;
    });
    try {
      var allcommentsapi = await comservice.getAllComments();
      setState(() {
        allcomments = allcommentsapi;
        isloading = false;
      });
    } catch (e) {
      print("Something is wrong "+e.toString());
    }
  }

  Future<void> deleteComment(int id, int index) async {
    final confirmation = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("DELETE COMMENT"),
        content: Text("Are you sure?"),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context, true);
            },
            child: Text("Cancel", style: TextStyle(color: Colors.purple)),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context, true);
            },
            child: Text("Delete", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
    if (confirmation == true) {
      try {
        await comservice.deleteComment(id);
        setState(() {
          allcomments.removeAt(index);
          showSucessMessage("Deleted successfully");
        });
      } catch (e) {
        showErrorMessage("Couldn't delete");
      }
    }
  }

  Future<void> showErrorMessage(String message) async {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: Duration(seconds: 10),
      ),
    );
  }

  Future<void> showSucessMessage(String message) async {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
        duration: Duration(seconds: 10),
      ),
    );
  }
}

// @override
// Widget build(BuildContext context) {
//   return Scaffold(
//       appBar: AppBar(
//         title: Text("All comments"),
//       ),
//       body: isloading
//           ? CircularProgressIndicator()
//           : ListView.builder(
//         itemCount: allcomments.length,
//         itemBuilder: (context, index) => {
//         final onecomment = allcomments[index];
//       return Card
//       (
//         color: Colors.deepOrange,
//         child: ListTile(
//           leading: Text(
//               '${index+1}'),
//           subtitle: Text("first name"),
//           trailing: Row(
//             children: [
//               TextButton(
//                   onPressed: (){
//                     Navigator.push(context, "/login");
//                   },
//                   child: Text("update")
//               ),
//               TextButton(onPressed: (){
//                 Navigator.pop(context);
//               },
//                   child: Text("data"))
//             ],
//           ),
//
//         ),
//       ),
//       }
//   ),
//   );
// }
