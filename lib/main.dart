import 'package:flutter/material.dart';
import 'package:modern_calculator/cal_design.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget{
  const MyApp({super.key});

  @override   
  Widget build(BuildContext context){
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Design(),
    );
  }
}