import 'package:flutter/material.dart';
import 'pages/home_page.dart';

void main() {
  runApp(const BMRApp());
}

class BMRApp extends StatelessWidget {
  const BMRApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kalkulator BMR',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.teal),
      home: const BMRPage(),
    );
  }
}
