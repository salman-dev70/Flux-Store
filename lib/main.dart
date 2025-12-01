import 'package:flutter/material.dart';
import 'package:flux_store/features/ScreenForAddtoFavourite/view/add_to_fav_screen.dart';
import 'package:flux_store/features/homepage/view/homepage.dart';
import 'package:flux_store/features/starting%20page/view/starting_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        fontFamily: 'ProductSans',
      ),
      home: StartingPage(),
    );
  }
}
