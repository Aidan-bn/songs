import 'package:flutter/material.dart';
import 'package:songs/utils/destinations.dart';

class Landing extends StatefulWidget {
  const Landing({super.key});

  @override
  State<Landing> createState() => _LandingState();
}

class _LandingState extends State<Landing> {

  int selectedIndex = 0;

  void changePage(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/Icona_maria_kiko.jpg",
            ),
            fit: BoxFit.cover
            ),
        ),
        child: allPages[selectedIndex].page
        ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        backgroundColor: const Color.fromARGB(255, 233, 179, 17),
        selectedItemColor: Colors.black,
        items: allPages.map((Destinations destination) {
          return BottomNavigationBarItem(
            icon: Icon(destination.icon, size: 30),
            label: destination.name,
          );
        }).toList(),
        onTap: changePage,
      ),
    );
  }
}

