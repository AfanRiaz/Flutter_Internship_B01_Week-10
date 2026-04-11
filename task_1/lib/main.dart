import 'package:flutter/material.dart';
import 'package:task_1/responsive/desktop_screen.dart';
import 'package:task_1/responsive/mobile_screen.dart';
import 'package:task_1/responsive/responsive_layout.dart';
import 'package:task_1/responsive/tablet_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: HomeScreen(),
    );
  }
}
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ResponsiveLayout(
          mobileScreen: MobileScreen(),
          desktopScreen: DesktopScreen(),
        tabletScreen: TabletScreen(),
      ),
    );
  }
}


