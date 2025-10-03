import 'package:flutter/material.dart';
import 'package:sample_api/view/home.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cat Facts',
      debugShowCheckedModeBanner: false,
      home: const CatFactPage(),
    );
  }
}
