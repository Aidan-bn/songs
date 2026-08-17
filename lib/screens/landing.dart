import 'package:flutter/material.dart';
import 'package:songs/utils/destinations.dart';

class Landing extends StatelessWidget {
  const Landing({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: double.infinity,
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/Icona_maria_kiko.jpg"),
            fit: BoxFit.cover,
          ),
        ),
        child: HomeScreen(),
      ),
      bottomNavigationBar: NavigationBar(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Card(
        color: Colors.transparent,
        elevation: 20,
        borderOnForeground: true,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Center(child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.music_note, color: Colors.amber, size: 100,),
              TextButton( 
                style: TextButton.styleFrom(
                  padding: EdgeInsets.all(18.0),
                  backgroundColor: Colors.black,
                ),
                onPressed: (){}, 
                child: Text("Bofya Kusikiliza", 
                style: TextStyle(color: Colors.amber, 
                ),
                ),
                ),
            ],
          )),
          // child: Text("Nyimbo za Njia ya Neokatekumenato", style: TextStyle(
          //   fontSize: 20, fontWeight: FontWeight(500)
          // ),
          ),
        //),
      ),
    );
  }
}

class NavigationBar extends StatefulWidget {
  const NavigationBar({
    super.key,
  });

  @override
  State<NavigationBar> createState() => _NavigationBarState();
}

class _NavigationBarState extends State<NavigationBar> {
  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      backgroundColor: Colors.amber[300],
      items: allPages.map((Destinations destinations){
        return BottomNavigationBarItem(
          icon: Icon(destinations.icon, color: const Color(0xFF5A5757), size: 30,),
          label: destinations.name,
          );
      }).toList()
      );
  }
}
