import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:mytask/view/screens/navigation_screen/bottom_navigation_screen.dart';
import 'navbar.dart';
import 'navtest.dart';

void main() {
  runApp(
      MyApp()
      );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      useInheritedMediaQuery: true,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      home:  MyHomePage(),
    );
  }
}
