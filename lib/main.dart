import 'package:flutter/material.dart';
import 'package:songs/screens/landing.dart';

void main() {
  runApp(const SongApp());
}

class SongApp extends StatelessWidget {
  const SongApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Songs With Faith Melody",
      home: Landing(),
    );
  }
}
