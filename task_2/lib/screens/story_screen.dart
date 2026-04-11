import 'package:flutter/material.dart';

class StoryViewer extends StatefulWidget {
  final int initialIndex;

  const StoryViewer({super.key, required this.initialIndex});

  @override
  State<StoryViewer> createState() => _StoryViewerState();
}

class _StoryViewerState extends State<StoryViewer> {
  final List<String> stories = List.generate(
    8,
        (index) => 'https://picsum.photos/40${index}',
  );

  late PageController controller;

  @override
  void initState() {
    super.initState();
    controller = PageController(initialPage: widget.initialIndex);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: PageView.builder(
        controller: controller,
        itemCount: stories.length,
        itemBuilder: (context, index) {
          return Center(
            child: Image.network(
              stories[index],
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
            ),
          );
        },
      ),
    );
  }
}