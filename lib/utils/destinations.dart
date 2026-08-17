import 'package:flutter/material.dart';

class Destinations {
  final String name;
  final IconData icon;

  Destinations({
    required this.name, 
    required this.icon
    });
}

List<Destinations> allPages = <Destinations>[
  Destinations(name: "News", icon: Icons.home),
  Destinations(name: "Songs", icon: Icons.music_note),
  Destinations(name: "Lessons", icon: Icons.class_)
];
