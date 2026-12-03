import 'package:api_class/view/home_page.dart';
import 'package:api_class/view/prayer_time.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      // home: HomePage(),
      home: PrayerTime(),
      debugShowCheckedModeBanner: false,
    );
  }
}
