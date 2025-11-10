import 'package:flutter/material.dart';
import 'package:untitled/screens/details_page.dart';
import 'package:untitled/screens/home_page.dart';

void main() {
  runApp(const MyApp());
}
class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Распоред за испити ',
      theme: ThemeData(
      ),
      routes: {
        "/": (context) => const HomePage(),
        "/details":(context)=>const DetailsPage()
      },
    );
  }
}