import 'package:flutter/material.dart';
import 'package:task_2/main.dart';
import 'package:task_2/screens/story_screen.dart';

import '../models/comments_model.dart';
import '../widgets/comments_sheet.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  List<Comment> comments = [
    Comment(
      user: "Ali",
      text: "Nice post!",
      replies: [
        Comment(
          user: "Ahmed",
          text: "Thanks bro!",
          replies: [
            Comment(
              user: "Sara",
              text: "Agree 👍",
            ),
          ],
        ),
      ],
    ),
    Comment(
      user: "John",
      text: "Awesome 🔥",
    ),
  ];
 final List<bool> _likes = List.generate(11, (index) => false);
  @override
  Widget build(BuildContext context) {
    mq = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        elevation: 2,
        title: Text('Instagram',style: TextStyle(
          fontFamily: 'instagram', fontSize: 22,
          letterSpacing: 2,
        ),),
        actions: [
      Padding(
        padding: EdgeInsets.all(mq.width * 0.01),
        child: IconButton(icon: Icon(Icons.add_box_outlined,size: 25),onPressed: (){},),
      ),
          Padding(
            padding: EdgeInsets.all(mq.width * 0.01),
            child: IconButton(icon:Icon(Icons.favorite_border,size: 25),onPressed: (){},),
          ),
          Padding(
            padding: EdgeInsets.all(mq.width * 0.01),
            child: IconButton(icon:Icon(Icons.textsms_outlined,size: 25),onPressed: (){},),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: 11,
        itemBuilder: (context, index){
          if(index == 0){
            return SizedBox(
              height: 110,
                child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: 8,
                itemBuilder: (context , index){
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => StoryViewer(
                            initialIndex: index,
                          ),
                        ),
                      );
                    },
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: mq.width * 0.008),
                      child: Stack(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Container(
                              padding: EdgeInsets.all(3),
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                gradient: index == 0
                                    ? null
                                    : LinearGradient(
                                  colors: [Colors.red, Colors.orange],
                                ),
                              ),
                              child: CircleAvatar(
                                radius: 30,
                                backgroundColor: Colors.black,
                                backgroundImage: index != 0
                                    ? NetworkImage('https://picsum.photos/200')
                                    : null,
                                child: index == 0
                                    ? Icon(Icons.add, color: Colors.white)
                                    : null,
                              ),
                            ),
                          ),

                          if (index == 0)
                            Positioned(
                              top: 0,
                              right: -10,
                              child: Container(
                                padding: EdgeInsets.all(mq.width * 0.01),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  color: Colors.white,
                                ),
                                child: Text(
                                  'Add story',
                                  style: TextStyle(fontSize: 8),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  );
                }));
          }
          return Card(
            elevation: 2,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  ListTile(
                    title: Text('User $index'),
                    leading: CircleAvatar(
                      radius: 30,
                      backgroundImage: NetworkImage('https://picsum.photos/400'),
                    ),
                    trailing: Icon(Icons.more_horiz),
                  ),
            AspectRatio(
              aspectRatio: 4 / 5,
              child: Image.network(
                "https://picsum.photos/500",
                fit: BoxFit.cover,
              ),),
                  Row(
                    children: [
                      IconButton(
                        icon:_likes[index]
                            ? Icon(Icons.favorite,color: Colors.red ) : Icon(Icons.favorite_border),
                        onPressed: (){
                        setState(() {
                          _likes[index] = !_likes[index];
                        });
                      },),
                      IconButton(icon: Icon(Icons.comment), onPressed: (){
                            showCommentsSheet(context,comments);
                      })
                    ],
                  )
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
void showCommentsSheet(BuildContext context, List<Comment> comments) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (context) {
      return CommentsSheet(comments: comments);
    },
  );
}
Widget buildComment(Comment comment, int level) {
  return Padding(
    padding: EdgeInsets.only(left: level * 15.0, top: 8),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.grey.shade200,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text("${comment.user}: ${comment.text}"),
        ),

        if (comment.replies.isNotEmpty)
          Column(
            children: comment.replies
                .map((r) => buildComment(r, level + 1))
                .toList(),
          ),
      ],
    ),
  );
}

