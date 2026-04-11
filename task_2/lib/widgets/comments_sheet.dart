import 'package:flutter/material.dart';

import '../models/comments_model.dart';
import '../screens/profile_screen.dart';
class CommentsSheet extends StatelessWidget {
  final List<Comment> comments;

  const CommentsSheet({super.key, required this.comments});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.7,
      padding: EdgeInsets.all(12),
      child: Column(
        children: [
          Text(
            "Comments",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          Expanded(
            child: ListView(
              children: comments
                  .map((c) => buildComment(c, 0))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}