import 'package:flutter/material.dart';
import 'package:songs/screens/lessons_page.dart';
import 'package:songs/screens/news_page.dart';
import 'package:songs/screens/song_page.dart';

class Destinations {
  final String name;
  final IconData icon;
  final Widget page;

  Destinations({required this.name, required this.icon, required this.page});
}

List<Destinations> allPages = <Destinations>[
  Destinations(name: "News", icon: Icons.notification_add, page:  NewsPage()),
  Destinations(name: "Songs", icon: Icons.list, page: const SongsPage()),
  Destinations(name: "Lessons", icon: Icons.book, page: const LessonsPages()),
];


