import 'package:flutter/material.dart';

class ResponsiveLayout extends StatelessWidget {
  final Widget mobileScreen;
  final Widget desktopScreen;
  final Widget tabletScreen;
  const ResponsiveLayout({
    super.key,
    required this.mobileScreen,
    required this.desktopScreen, required this.tabletScreen});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
        builder: (context, constraints){
          if(constraints.maxWidth < 600){
            return mobileScreen;
          }
          else if(constraints.maxWidth > 600 && constraints.maxWidth <1200){
            return tabletScreen;
          }
          else {
            return desktopScreen;
          }
        }
    );
  }
}
