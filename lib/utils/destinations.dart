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
  Destinations(name: "News", icon: Icons.notification_add),
  Destinations(name: "Songs", icon: Icons.list),
  Destinations(name: "Lessons", icon: Icons.book)
];
