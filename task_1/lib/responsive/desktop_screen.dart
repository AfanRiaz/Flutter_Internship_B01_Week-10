import 'package:flutter/material.dart';

class DesktopScreen extends StatelessWidget {
  const DesktopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.green.withAlpha(120),
      appBar: AppBar(
        centerTitle: true,
        title: Text("D E S K T O P"),
        backgroundColor: Colors.green.withAlpha(80),
      ),
      body: Row(
        children: [
          Expanded(
              flex: 1,
              child: Container(color: Colors.greenAccent,child: Center(child: Text('Slide Bar'),),)),
          SizedBox(width: mq.width * 0.004,),
          Expanded(
              flex: 3,
              child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                    crossAxisSpacing: 10,
                    mainAxisSpacing: 10
                  ),
                  itemCount: 10,
                  itemBuilder: (context, index){
                    return Container(color: Colors.grey.withAlpha(20),child: Text('item $index'),);
                  })
          )
        ],

      ),
    );
  }
}
