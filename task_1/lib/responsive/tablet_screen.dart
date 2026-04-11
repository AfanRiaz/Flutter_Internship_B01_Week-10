import 'package:flutter/material.dart';

class TabletScreen extends StatelessWidget {
  const TabletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.grey.withAlpha(120),
      appBar: AppBar(
        centerTitle: true,
        title: Text("T A B L E T"),
        backgroundColor: Colors.grey.withAlpha(80),
      ),
      body: Row(
        children: [
          Expanded(
              flex: 1,
              child: Container(color: Colors.greenAccent,child: Center(child: Text('Slide Bar'),),)),
          SizedBox(width: mq.width * 0.004,),
          Expanded(
              flex: 1,
              child: GridView.builder(
                padding: EdgeInsets.symmetric(horizontal: mq.width * 0.01,vertical: mq.height * 0.01),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 1,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10
                  ),
                  itemCount: 10,
                  itemBuilder: (context, index){
                    return Container(color: Colors.grey.withAlpha(20),child: Text('item $index'),);
                  })
          ),
        ],

      ),
    );
  }
}
