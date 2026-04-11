import 'package:flutter/material.dart';
import 'package:task_1/main.dart';

class MobileScreen extends StatelessWidget {
  const MobileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.blue.withAlpha(120),
      appBar: AppBar(
        centerTitle: true,
        title: Text("M O B I L E"),
        backgroundColor: Colors.blue.withAlpha(80),
      ),
      body: GridView.builder(
        padding: EdgeInsets.symmetric(horizontal: mq.width * .02, vertical: mq.height * .01),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 1,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10
          ),
          itemCount: 10,
        itemBuilder: (context, index){
            return Container(
              color: Colors.blueAccent,
              child: Center(child: Text("Item $index"),),
            );
        },
      ),
    );
  }
}
