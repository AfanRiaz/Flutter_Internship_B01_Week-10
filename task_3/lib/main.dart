import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:theme_app/provider/theme_provider.dart';

late Size mq;
void main() {

  runApp(
    ChangeNotifierProvider(create: (context){
      return ThemeProvider();
    },
        child: const MyApp()
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(builder: (context , themeProvider, child){
      return MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: ThemeData.light(),
        darkTheme: ThemeData.dark(),
        themeMode: themeProvider.themeMode,
        home: HomePage(),
      );
    });

  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}
bool isDark = false;
class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<ThemeProvider>(context);
    mq = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        title: Text('Theme App'),
        actions: [
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.wb_sunny, color: Colors.orange),
              Switch(
                value: provider.themeMode == ThemeMode.dark,
                onChanged: (value) {
                  provider.toggleTheme(value);
                },
              ),
              Icon(Icons.nightlight_round, color: Colors.blue),
            ],
          )
        ],
        centerTitle: true,

      ),

      body: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: Center(
          child: Column(
            children: [
              Container(
                height: mq.height * .45,
                width: mq.width * .90,
                margin: EdgeInsets.symmetric(horizontal: mq.width * .02),
                padding: EdgeInsets.symmetric(horizontal: mq.width * .02, vertical: mq.height * .02),
                decoration: BoxDecoration(
                  color: Theme.of(context).brightness == Brightness.dark? Colors.grey[900]:Colors.grey[200],
                  borderRadius: BorderRadius.circular(10),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: mq.width * .90,
                      child: Card(
                        elevation: 2,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text('Hello@gmail.com\nAfan Riaz',style: TextStyle(
                          ),),
                        ),
                      ),

                    ),

                    SizedBox(
                      width: mq.width * .70,
                      child: Card(
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Row(
                            children: [
                              Container(
                                height: mq.height * .07,
                                width: mq.width * .09,
                                decoration: BoxDecoration(
                                  color: shimmerBase(context),
                                  shape: BoxShape.circle,
                                ),
                              ),

                              SizedBox(width: 10),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      height: mq.height * .015,
                                      decoration: BoxDecoration(
                                          color: shimmerBase(context),
                                          borderRadius: BorderRadius.circular(10)
                                      ),
                                      width: double.infinity,
                                    ),
                                    SizedBox(height: 8),
                                    Container(
                                      height: mq.height * .015,
                                      decoration: BoxDecoration(
                                        color: shimmerBase(context),
                                        borderRadius: BorderRadius.circular(10)
                                      ),
                                      width: mq.width * .30,
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: mq.width * .70,
                      child: Card(
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Row(
                            children: [
                              Container(
                                height: mq.height * .07,
                                width: mq.width * .09,
                                decoration: BoxDecoration(
                                  color: shimmerBase(context),
                                  shape: BoxShape.circle,
                                ),
                              ),

                              SizedBox(width: 10),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      height: mq.height * .015,
                                      decoration: BoxDecoration(
                                          color: shimmerBase(context),
                                          borderRadius: BorderRadius.circular(10)
                                      ),
                                      width: double.infinity,
                                    ),
                                    SizedBox(height: 8),
                                    Container(
                                      height: mq.height * .015,
                                      decoration: BoxDecoration(
                                        color: shimmerBase(context),
                                        borderRadius: BorderRadius.circular(10)
                                      ),
                                      width: mq.width * .30,
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

              ),
              SizedBox(height: 10,),
              Container(
                height: mq.height * .45,
                width: mq.width * .90,
                margin: EdgeInsets.symmetric(horizontal: mq.width * .02),
                padding: EdgeInsets.symmetric(horizontal: mq.width * .02, vertical: mq.height * .02),
                decoration: BoxDecoration(
                  color: Theme.of(context).brightness == Brightness.dark? Colors.grey[900]:Colors.grey[200],
                  borderRadius: BorderRadius.circular(10),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: mq.width * .90,
                      child: Card(
                        elevation: 2,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Text('Hello@gmail.com\nAfan Riaz',style: TextStyle(
                          ),),
                        ),
                      ),

                    ),

                    SizedBox(
                      width: mq.width * .70,
                      child: Card(
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Row(
                            children: [
                              Container(
                                height: mq.height * .07,
                                width: mq.width * .09,
                                decoration: BoxDecoration(
                                  color: shimmerBase(context),
                                  shape: BoxShape.circle,
                                ),
                              ),

                              SizedBox(width: 10),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      height: mq.height * .015,
                                      decoration: BoxDecoration(
                                          color: shimmerBase(context),
                                          borderRadius: BorderRadius.circular(10)
                                      ),
                                      width: double.infinity,
                                    ),
                                    SizedBox(height: 8),
                                    Container(
                                      height: mq.height * .015,
                                      decoration: BoxDecoration(
                                          color: shimmerBase(context),
                                        borderRadius: BorderRadius.circular(10)
                                      ),
                                      width: mq.width * .30,
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(
                      width: mq.width * .70,
                      child: Card(
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(12.0),
                          child: Row(
                            children: [
                              Container(
                                height: mq.height * .07,
                                width: mq.width * .09,
                                decoration: BoxDecoration(
                                  color: shimmerBase(context),
                                  shape: BoxShape.circle,
                                ),
                              ),

                              SizedBox(width: 10),

                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      height: mq.height * .015,
                                      decoration: BoxDecoration(
                                          color: shimmerBase(context),
                                          borderRadius: BorderRadius.circular(10)
                                      ),
                                      width: double.infinity,
                                    ),
                                    SizedBox(height: 8),
                                    Container(
                                      height: mq.height * .015,
                                      decoration: BoxDecoration(
                                        color: shimmerBase(context),
                                        borderRadius: BorderRadius.circular(10)
                                      ),
                                      width: mq.width * .30,
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

              ),
            ],
          ),
        ),
      ),
    );
  }
}


Color shimmerBase(BuildContext context) {
  return Theme.of(context).brightness == Brightness.dark
      ? Colors.grey[800]!
      : Colors.grey[300]!;
}

Color shimmerHighlight(BuildContext context) {
  return Theme.of(context).brightness == Brightness.dark
      ? Colors.grey[700]!
      : Colors.grey[100]!;
}