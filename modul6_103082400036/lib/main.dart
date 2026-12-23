import 'package:flutter/material.dart';
import 'package:modul6_103082400036/main_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Jurnal Modul 6-I Gede Putu Artha',
      theme: ThemeData(),
      home: MyWidget(),
    );
  }
}