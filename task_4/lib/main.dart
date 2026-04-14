import 'dart:math';
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {

  List<Offset?> points = [];
  late AnimationController controller;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: Duration(seconds: 60),
    )..repeat();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(title: Text("Custom Paint App")),
      body: SingleChildScrollView(
        child: Column(
          children: [

            // 🔵 Progress Indicator
            SizedBox(
              height: 200,
              child: CustomPaint(
                painter: CustomProgressPainter(0.7),
                child: Center(child: Text("70%")),
              ),
            ),

            Divider(),

            // ✍️ Signature Pad
            Text("Signature Pad"),
            Container(
              height: 200,
              color: Colors.grey[200],
              child: GestureDetector(
                onPanUpdate: (details) {
                  RenderBox box = context.findRenderObject() as RenderBox;
                  setState(() {
                    points.add(
                      box.globalToLocal(details.globalPosition),
                    );
                  });
                },
                onPanEnd: (details) => points.add(null),
                child: CustomPaint(
                  size: Size(double.infinity, double.infinity),
                  painter: SignaturePainter(points),
                ),
              ),
            ),

            Divider(),

            // 📊 Bar Chart
            SizedBox(
              height: 200,
              child: CustomPaint(
                size: Size(double.infinity, 200),
                painter: BarChartPainter([50, 100, 75, 120]),
              ),
            ),

            Divider(),

            // 🕒 Clock
            SizedBox(
              height: 250,
              child: AspectRatio(
                aspectRatio: 1,
                child: AnimatedBuilder(
                  animation: controller,
                  builder: (context, child) {
                    DateTime now = DateTime.now();
                    return CustomPaint(
                      size: Size(double.infinity, 250),
                      painter: ClockPainter(
                        now.second.toDouble(),
                        now.minute.toDouble(),
                        now.hour.toDouble(),
                      ),
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

//////////////////////////////////////////////////////////
// 🔵 PROGRESS PAINTER
//////////////////////////////////////////////////////////

class CustomProgressPainter extends CustomPainter {
  final double progress;

  CustomProgressPainter(this.progress);

  @override
  void paint(Canvas canvas, Size size) {
    Offset center = Offset(size.width / 2, size.height / 2);
    double radius = 80;

    Paint bgPaint = Paint()
      ..color = Colors.grey
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10;

    Paint progressPaint = Paint()
      ..color = Colors.blue
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10;

    canvas.drawCircle(center, radius, bgPaint);

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -pi / 2,
      2 * pi * progress,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

//////////////////////////////////////////////////////////
// ✍️ SIGNATURE PAINTER
//////////////////////////////////////////////////////////

class SignaturePainter extends CustomPainter {
  final List<Offset?> points;

  SignaturePainter(this.points);

  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()
      ..color = Colors.black
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    for (int i = 0; i < points.length - 1; i++) {
      if (points[i] != null && points[i + 1] != null) {
        canvas.drawLine(points[i]!, points[i + 1]!, paint);
      }
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

//////////////////////////////////////////////////////////
// 📊 BAR CHART PAINTER
//////////////////////////////////////////////////////////

class BarChartPainter extends CustomPainter {
  final List<double> data;

  BarChartPainter(this.data);

  @override
  void paint(Canvas canvas, Size size) {
    Paint paint = Paint()..color = Colors.blue;

    double barWidth = size.width / (data.length * 2);
    List<String> labels = ["A", "B", "C", "D"];

    for (int i = 0; i < data.length; i++) {
      double left = i * 2 * barWidth;
      double top = size.height - data[i];

      Rect rect = Rect.fromLTWH(left, top, barWidth, data[i]);
      canvas.drawRect(rect, paint);

      // Labels
      TextPainter tp = TextPainter(
        text: TextSpan(
          text: labels[i],
          style: TextStyle(color: Colors.black, fontSize: 12),
        ),
        textDirection: TextDirection.ltr,
      );

      tp.layout();
      tp.paint(canvas, Offset(left, size.height - 15));
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}

//////////////////////////////////////////////////////////
// 🕒 CLOCK PAINTER
//////////////////////////////////////////////////////////

class ClockPainter extends CustomPainter {
  final double seconds;
  final double minutes;
  final double hours;

  ClockPainter(this.seconds, this.minutes, this.hours);

  @override
  void paint(Canvas canvas, Size size) {
    Offset center = Offset(size.width / 2, size.height / 2);
    double radius = size.width / 2;

    Paint paint = Paint()
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;

    // Circle
    canvas.drawCircle(center, radius, paint);

    // Correct angles (start from top)
    double secAngle = 2 * pi * (seconds / 60) - pi / 2;
    double minAngle = 2 * pi * (minutes / 60) - pi / 2;
    double hourAngle = 2 * pi * ((hours % 12) / 12) - pi / 2;

    // Second hand
    canvas.drawLine(
      center,
      Offset(
        center.dx + radius * 0.8 * cos(secAngle),
        center.dy + radius * 0.8 * sin(secAngle),
      ),
      paint..color = Colors.red,
    );

    // Minute hand
    canvas.drawLine(
      center,
      Offset(
        center.dx + radius * 0.6 * cos(minAngle),
        center.dy + radius * 0.6 * sin(minAngle),
      ),
      paint..color = Colors.black,
    );

    // Hour hand
    canvas.drawLine(
      center,
      Offset(
        center.dx + radius * 0.4 * cos(hourAngle),
        center.dy + radius * 0.4 * sin(hourAngle),
      ),
      paint..color = Colors.blue,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}