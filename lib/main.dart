import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:restaurantappui/landingscreen.dart';
import 'package:restaurantappui/constants.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      SystemUiOverlayStyle(statusBarColor: COLOR_GREEN),
    );
    return LayoutBuilder(
      builder: (context, constraints) {
        return MaterialApp(theme: ThemeData(textTheme: defaultText));
      },
    );
  }
}
